require "rails_helper"
require "base64"

RSpec.describe "Integrated trial configuration", type: :request do
  before do
    skip "requires JOSH_TRIAL_MODE=integrated" unless JoshTrial.integrated?
  end

  let(:headers) do
    { "HTTP_AUTHORIZATION" => "Basic #{Base64.strict_encode64("#{ENV.fetch('JOSH_TRIAL_USERNAME')}:#{ENV.fetch('JOSH_TRIAL_PASSWORD')}")}" }
  end

  it "uses ORCID Sandbox and the explicitly configured test repositories" do
    post "/auth/orcid", headers: headers
    expect(response).to have_http_status(:redirect)
    expect(response.location).to start_with("https://sandbox.orcid.org/oauth/authorize?")
    expect(GITHUB).to be_a(Octokit::Client)
    expect(Repository.nwo).to eq(ENV.fetch("JOSH_TRIAL_REVIEWS_REPOSITORY"))
    expect(Repository.papers).to eq(ENV.fetch("JOSH_TRIAL_PAPERS_REPOSITORY"))

    post "/trial/login", params: { role: "editor" }, headers: headers
    expect(response).to have_http_status(:not_found)
    post "/papers/api_deposit", headers: headers
    expect(response).to have_http_status(:forbidden)
  end
end
