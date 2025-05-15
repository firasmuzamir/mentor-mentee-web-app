require "rspec"

RSpec.feature "Admin Request Account" do
  context "When valid email is entered" do
    scenario "Sends the request" do
      visit "/adminrequestaccount"
      fill_in "admin_email_request", with: "adminrequestsuccess@test.com"
      click_on "Submit"

      expect(page).to have_content "Request sent!"
    end
  end

  context "When invalid email is entered: email exists in AdminEmailRequest database" do
    scenario "Sends the request" do
      visit "/adminrequestaccount"
      fill_in "admin_email_request", with: "adminrequestfail@test.com"
      click_on "Submit"

      expect(page).to have_content "This email has already been requested"
    end
  end

  context "When invalid email is entered: email exists in User database" do
    scenario "Sends the request" do
      visit "/adminrequestaccount"
      fill_in "admin_email_request", with: "admin@test.com"
      click_on "Submit"

      expect(page).to have_content "This email is already in use as an admin"
    end
  end
end
