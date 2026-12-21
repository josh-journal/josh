require "spec_helper"
require "open3"
require "tmpdir"
require "fileutils"

RSpec.describe "Docker startup validation" do
  let(:script) { File.expand_path("../../bin/docker-start", __dir__) }
  let(:environment) do
    {
      "POSTGRES_PASSWORD" => "a" * 32,
      "SECRET_KEY_BASE" => "b" * 64,
      "JOSH_SITE_URL" => "https://example.test"
    }
  end

  def expect_rejected(env, message)
    _, stderr, status = Open3.capture3(env, "bash", script)
    expect(status).not_to be_success
    expect(stderr).to include(message)
  end

  it "rejects a database password that is too short or unsuitable for the URL" do
    %w[short abcdefghijklmnopqrstuvwxyz123456].each do |password|
      expect_rejected(environment.merge("POSTGRES_PASSWORD" => password), "POSTGRES_PASSWORD")
    end
  end

  it "rejects a short Rails secret" do
    expect_rejected(environment.merge("SECRET_KEY_BASE" => "short"), "SECRET_KEY_BASE")
  end

  it "rejects non-HTTPS URLs and URLs that are not origins" do
    ["http://example.test", "https://example.test/path", "https://example.test/?q=1"].each do |url|
      expect_rejected(environment.merge("JOSH_SITE_URL" => url), "JOSH_SITE_URL")
    end
  end

  it "removes a stale PID file before starting the server" do
    pid_file = "/tmp/josh-server.pid"

    Dir.mktmpdir do |dir|
      FileUtils.mkdir_p(File.join(dir, "bin"))
      # Stand-in for bin/rails: like Rails, refuses to serve if the file exists.
      File.write(File.join(dir, "bin/rails"), <<~BASH)
        #!/usr/bin/env bash
        [[ "$1" == "server" ]] || exit 0
        [[ ! -e #{pid_file} ]] || { echo "A server is already running"; exit 1; }
        echo "server started"
      BASH
      FileUtils.chmod(0o755, File.join(dir, "bin/rails"))
      File.write(pid_file, "1")

      stdout, _, status = Open3.capture3(environment, "bash", script, chdir: dir)
      expect(stdout).to include("server started")
      expect(status).to be_success
    end
  ensure
    FileUtils.rm_f(pid_file)
  end
end
