require "rails_helper"

RSpec.describe JoshTrial do
  describe ".validate!" do
    it "rejects an unknown mode" do
      allow(described_class).to receive(:mode).and_return("unknown")
      expect { described_class.validate! }.to raise_error("Invalid JOSH_TRIAL_MODE: unknown")
    end

    it "requires access credentials for a test environment" do
      allow(described_class).to receive(:mode).and_return("simulated")
      allow(ENV).to receive(:[]).and_call_original
      allow(ENV).to receive(:[]).with("JOSH_TRIAL_USERNAME").and_return(nil)
      expect { described_class.validate! }.to raise_error("JOSH_TRIAL_USERNAME is required for test mode")
    end
  end

  describe JoshTrial::BasicAuth do
    let(:app) { ->(_env) { [200, {}, ["ok"]] } }
    let(:middleware) { described_class.new(app, "test") { |u, p| u == "user" && p == "pass" } }

    def call(method, path)
      middleware.call(Rack::MockRequest.env_for(path, method: method)).first
    end

    it "requires the password for pages in every test mode" do
      allow(JoshTrial).to receive(:mode).and_return("integrated")
      expect(call("GET", "/")).to eq(401)
      expect(call("GET", "/dispatch")).to eq(401)
    end

    it "lets the GitHub webhook and bot API through in the integrated trial" do
      allow(JoshTrial).to receive(:mode).and_return("integrated")
      expect(call("POST", "/dispatch")).to eq(200)
      expect(call("POST", "/papers/api_start_review")).to eq(200)
      expect(call("POST", "/papers/api_start_review/../../admin")).to eq(401)
    end

    it "keeps them protected in the simulated trial" do
      allow(JoshTrial).to receive(:mode).and_return("simulated")
      expect(call("POST", "/dispatch")).to eq(401)
      expect(call("POST", "/papers/api_start_review")).to eq(401)
    end
  end
end
