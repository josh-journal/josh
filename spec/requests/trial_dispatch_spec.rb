require "rails_helper"

RSpec.describe "Bot API and webhooks in test modes", type: :request do
  let(:blocked) { "This integration is unavailable in test mode." }

  def stub_trial_mode(mode)
    allow(JoshTrial).to receive(:mode).and_return(mode)
    allow(JoshTrial).to receive(:authenticate).and_return(true)
  end

  def stub_env(key, value)
    allow(ENV).to receive(:[]).and_call_original
    allow(ENV).to receive(:[]).with(key).and_return(value)
  end

  let(:headers) { { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("u", "p") } }

  context "in the simulated trial" do
    before { stub_trial_mode("simulated") }

    it "blocks webhooks and every bot API action" do
      post "/dispatch", headers: headers
      expect(response).to have_http_status(:forbidden)
      expect(response.body).to eq(blocked)

      post "/papers/api_assign_editor", params: { id: 1, editor: "x" }, headers: headers
      expect(response).to have_http_status(:forbidden)
      expect(response.body).to eq(blocked)
    end
  end

  context "in the integrated trial" do
    before { stub_trial_mode("integrated") }

    it "lets bot API calls through to their secret check" do
      stub_env("BOT_SECRET", "staging-secret")
      post "/papers/api_assign_editor", params: { id: 1, editor: "x", secret: "wrong" }, headers: headers
      expect(response).to have_http_status(:forbidden)
      expect(response.body).not_to eq(blocked)
    end

    it "lets webhooks through to their signature check" do
      stub_env("GH_SECRET", "")
      post "/dispatch", headers: headers
      expect(response).to have_http_status(:service_unavailable)
    end

    it "still blocks deposits and retractions" do
      %w[/papers/api_deposit /papers/api_retract].each do |path|
        post path, params: { secret: "staging-secret" }, headers: headers
        expect(response).to have_http_status(:forbidden)
        expect(response.body).to eq(blocked)
      end
    end
  end
end
