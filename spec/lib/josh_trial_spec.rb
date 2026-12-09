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
end
