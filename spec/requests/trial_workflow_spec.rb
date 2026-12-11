require "rails_helper"
require "base64"

RSpec.describe "Trial workflow", type: :request do
  before do
    skip "requires JOSH_TRIAL_MODE=simulated" unless JoshTrial.simulated?
    allow(JournalFeatures).to receive(:tracks?).and_return(false)
    # The trial uses its own search index; create it as the app does at boot.
    Paper.reindex unless Paper.search_index.exists?
  end

  let(:headers) do
    { "HTTP_AUTHORIZATION" => "Basic #{Base64.strict_encode64("#{ENV.fetch('JOSH_TRIAL_USERNAME')}:#{ENV.fetch('JOSH_TRIAL_PASSWORD')}")}" }
  end

  it "requires access credentials and does not expose the bot endpoint" do
    get "/"
    expect(response).to have_http_status(:unauthorized)

    get "/", headers: headers
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("TEST ENVIRONMENT")
    expect(response.body).to include("Official submissions remain closed", "Documentation")
    expect(response.body).not_to include("JOSH is under development. Editorial guidance is draft")

    get "/assets/josh-logo.png"
    expect(response).to have_http_status(:unauthorized)

    post "/papers/api_deposit", headers: headers
    expect(response).to have_http_status(:forbidden)

    post "/auth/orcid", headers: headers
    expect(response).to have_http_status(:not_found)

    post "/trial/login", params: { role: "administrator" }, headers: headers
    expect(response).to have_http_status(:bad_request)

    get "/dashboard/trial-editor", headers: headers.merge("HTTP_REFERER" => "http://www.example.com/dashboard/trial-editor")
    expect(response).to redirect_to(root_path)
  end

  it "lets test users submit and move a paper through simulated pre-review and review" do
    expect(Notifications).not_to receive(:submission_email)
    expect(Notifications).not_to receive(:author_submission_email)
    expect(Open3).not_to receive(:capture3)
    expect(GITHUB).to be_a(TrialGithub)

    post "/trial/login", params: { role: "author" }, headers: headers
    expect(response).to redirect_to(root_path)
    get "/papers/new", headers: headers
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Draft hardware review checklist")
    expect(response.body).to include("hardware-focused datasets, protocols and critical reviews", "does not yet capture", "does not check the proposed six-month public history", "Critical reviews are exempt")
    expect(response.body).to include("Do not include personal data", "A confidential disclosure route has not yet been established")
    expect(response.body).to include('for="paper_git_branch"', 'for="paper_submission_kind"', 'for="paper_suggested_subject"')
    get trial_hardware_checklist_path, headers: headers
    expect(response.body).to include("Pilot draft", "Independently reproduced", "six-month public repository history", "Critical reviews are exempt", "hardware has not yet been built", "at least two independent reviewers", "certification is not a proposed requirement")

    post "/papers", params: {
      paper: {
        title: "Test hardware", repository_url: "https://github.com/example/hardware",
        software_version: "v1.0", submission_kind: "new", body: "A test submission"
      }
    }, headers: headers
    expect(response).to have_http_status(:found)
    paper = Paper.find_by!(title: "Test hardware")
    expect(response).to redirect_to(paper_path(paper))
    expect(paper.state).to eq("submitted")

    post start_meta_review_paper_path(paper), params: { editor: "" }, headers: headers
    expect(paper.reload).to be_submitted
    expect(TrialIssue.count).to eq(0)

    post "/trial/login", params: { role: "editor" }, headers: headers
    get "/dashboard/incoming", headers: headers
    expect(response).to have_http_status(:ok)
    get "/aeic", headers: headers
    expect(response).to have_http_status(:ok)
    get paper_path(paper), headers: headers
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("TEST ENVIRONMENT", "Start pre review", "Draft hardware review checklist", "Project repository", "The editorial bot is unavailable")

    post start_meta_review_paper_path(paper), params: { editor: "" }, headers: headers
    expect(response).to redirect_to(paper_path(paper))
    expect(paper.reload.state).to eq("review_pending")
    expect(TrialIssue.find(paper.meta_review_issue_id).title).to include("Test hardware")
    post start_meta_review_paper_path(paper), params: { editor: "" }, headers: headers
    expect(paper.reload).to be_review_pending
    expect(TrialIssue.count).to eq(1)
    get paper_path(paper), headers: headers
    expect(response.body).to include("Start test review")

    post start_review_paper_path(paper), params: { editor: "trial-editor", reviewer: "" }, headers: headers
    expect(paper.reload.state).to eq("review_pending")
    post start_review_paper_path(paper), params: { editor: "not-an-editor", reviewer: "reviewer" }, headers: headers
    expect(paper.reload).to be_review_pending
    post start_review_paper_path(paper), params: { editor: "trial-editor", reviewer: "reviewer, " }, headers: headers
    expect(paper.reload).to be_review_pending
    expect(TrialIssue.count).to eq(1)

    post start_review_paper_path(paper), params: { editor: "@trial-editor", reviewer: " @trial-reviewer " }, headers: headers
    expect(response).to redirect_to(paper_path(paper))
    expect(paper.reload.state).to eq("under_review")
    expect(TrialIssue.find(paper.review_issue_id).title).to include("Test hardware")
    expect(TrialIssue.find(paper.review_issue_id).body).to include("@trial-reviewer")
    expect(TrialIssue.find(paper.review_issue_id).body).not_to include("@@trial-reviewer")
    expect(paper.review_url).to eq("/trial/issues/#{paper.review_issue_id}")
    get paper.review_url, headers: headers
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("no GitHub issue was created")

    post "/trial/login", params: { role: "author" }, headers: headers
    post change_state_paper_path(paper), params: { state: "withdrawn" }, headers: headers
    expect(paper.reload).to be_under_review

    post "/trial/login", params: { role: "editor" }, headers: headers
    post change_state_paper_path(paper), params: { state: "accepted" }, headers: headers
    expect(paper.reload).to be_under_review
    post change_state_paper_path(paper), params: { state: "withdrawn" }, headers: headers
    expect(paper.reload).to be_withdrawn
  end
end

RSpec.describe "Trial checklist outside trial mode", type: :request do
  it "is unavailable when trial mode is off" do
    skip "requires JOSH_TRIAL_MODE=off" if JoshTrial.enabled?
    get trial_hardware_checklist_path
    expect(response).to have_http_status(:not_found)
  end
end
