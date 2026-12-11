require "rails_helper"

feature "About page" do
  scenario "shows the independent JOSH project status without inherited editorial policies" do
    allow(Rails.application.settings).to receive(:[]).and_call_original
    allow(Rails.application.settings).to receive(:[]).with(:submissions_open).and_return(false)

    visit about_path

    expect(page).to have_content("Journal of Open Source Hardware")
    expect(page).to have_content("JOSH is not affiliated with Open Journals")
    expect(page).to have_content("Submissions are not open")
    expect(page).to_not have_content("Editorial Board")
    expect(page).to_not have_content("Publisher")
  end
end
