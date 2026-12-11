require "rails_helper"

# The editorial bot (Buffy's external_call) posts a JSON body with the secret
# inside it. These examples call the API the same way.
RSpec.describe "Editorial bot API with JSON bodies", type: :request do
  let(:json) { { "CONTENT_TYPE" => "application/json", "ACCEPT" => "application/json" } }
  let!(:editor) { create(:editor, login: "mouse") }
  let!(:paper) { create(:review_pending_paper, meta_review_issue_id: 1234, user_id: create(:user).id) }

  it "starts the review and returns the new review issue number" do
    allow(GITHUB).to receive(:create_issue).and_return(double(number: 1235))
    body = { secret: "testBOTsecret", id: 1234, editor: "mouse", reviewers: "mickey,minnie", branch: "" }

    post "/papers/api_start_review", params: body.to_json, headers: json

    expect(response).to have_http_status(:created)
    expect(JSON.parse(response.body)["review_issue_id"]).to eq(1235)
    expect(paper.reload).to be_under_review
    expect(paper.reviewers).to eq(["@mickey", "@minnie"])
    expect(paper.editor).to eq(editor)
  end

  it "assigns the editor sent with the @ prefix" do
    post "/papers/api_assign_editor", params: { secret: "testBOTsecret", id: 1234, editor: "@mouse" }.to_json, headers: json

    expect(response).to have_http_status(:no_content)
    expect(paper.reload.editor).to eq(editor)
  end

  it "rejects calls with a wrong secret" do
    post "/papers/api_reject", params: { secret: "wrong", id: 1234 }.to_json, headers: json

    expect(response).to have_http_status(:forbidden)
    expect(paper.reload).to be_review_pending
  end
end
