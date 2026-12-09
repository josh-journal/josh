require "rails_helper"

describe Notifications, type: :mailer do
  before { skip_paper_repo_url_check }

  it "should include the idea text in the body" do
    paper = create(:paper, title: "Nice paper!")
    mail = Notifications.submission_email(paper)

    expected_recipients = [paper.track.aeic_emails + Notifications::EDITOR_EMAILS].flatten
    expect(mail.subject).to match /Nice paper/
    expect(mail.recipients).to match_array expected_recipients
  end

  it "should tell users that submissions are closed" do
    paper = create(:paper, title: "Nice paper!")
    mail = Notifications.author_submission_email(paper)

    expect(mail.text_part.body).to match /Submissions are not currently open/
    expect(mail.text_part.body).to match /no editorial review workflow is configured/
  end

  it "should point users to the JOSH repository" do
    paper = create(:paper, title: "Nice paper!")
    mail = Notifications.author_submission_email(paper)

    expect(mail.text_part.body).to match %r{https://github\.com/josh-journal/josh}
  end
end
