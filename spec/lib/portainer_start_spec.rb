require "spec_helper"
require "open3"

RSpec.describe "Portainer startup validation" do
  let(:script) { File.expand_path("../../bin/portainer-start", __dir__) }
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
end
