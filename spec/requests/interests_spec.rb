require "rails_helper"

describe "Expressions of interest", type: :request do
  let(:valid_params) do
    {
      interest_expression: {
        name: "Ada Lovelace",
        email: "ada@example.org",
        github: "@ada-l",
        role: "reviewer",
        notes: "Electronics and instrumentation.",
        consent: "1",
        website: ""
      }
    }
  end

  before do
    ActionMailer::Base.deliveries.clear
    Rails.cache.clear
  end

  it "shows the form with the requested role preselected" do
    get get_involved_path(role: "editor")

    expect(response).to be_successful
    expect(response.body).to include("Get involved with JOSH")
    expect(Capybara.string(response.body)).to have_select("interest_expression[role]", selected: "Editor")
  end

  it "emails a valid expression of interest to the contact address" do
    post get_involved_path, params: valid_params

    expect(response).to redirect_to(get_involved_path(sent: 1))
    expect(ActionMailer::Base.deliveries.size).to eq(1)

    mail = ActionMailer::Base.deliveries.last
    expect(mail.to).to eq([Rails.application.settings[:contact_email]])
    expect(mail.reply_to).to eq(["ada@example.org"])
    expect(mail.subject).to include("Reviewer", "Ada Lovelace")
    expect(mail.body.encoded).to include("https://github.com/ada-l", "Electronics and instrumentation.")

    follow_redirect!
    expect(response.body).to include("Your message has been sent")
  end

  it "rejects missing required fields and consent without sending email" do
    post get_involved_path, params: { interest_expression: valid_params[:interest_expression].merge(email: "not-an-email", consent: "0", role: "") }

    expect(response).to have_http_status(:unprocessable_entity)
    expect(response.body).to include("Email is not a valid email address", "Consent is required", "Role must be selected")
    expect(ActionMailer::Base.deliveries).to be_empty
  end

  it "silently drops submissions that fill in the honeypot field" do
    post get_involved_path, params: { interest_expression: valid_params[:interest_expression].merge(website: "http://spam.example") }

    expect(response).to redirect_to(get_involved_path(sent: 1))
    expect(ActionMailer::Base.deliveries).to be_empty
  end

  it "limits repeated submissions from the same client" do
    headers = { "CF-Connecting-IP" => "203.0.113.7" }
    5.times { post get_involved_path, params: valid_params, headers: headers }
    post get_involved_path, params: valid_params, headers: headers

    expect(ActionMailer::Base.deliveries.size).to eq(5)
    follow_redirect!
    expect(response.body).to include("Too many messages")
  end

  it "is unavailable when outbound email is disabled" do
    allow(ActionMailer::Base).to receive(:perform_deliveries).and_return(false)

    get get_involved_path
    expect(response).to have_http_status(:not_found)
    expect(response.body).to include(Rails.application.settings[:contact_email])
  end
end
