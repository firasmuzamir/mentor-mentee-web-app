require "rspec"

RSpec.describe "Admin Request Account" do
  context "When valid email is entered" do
    it "Sends the request" do
      visit "/adminrequestaccount"
      fill_in "admin_email_request", with: "adminrequestsuccess@test.com"
      click_on "Submit"

      assert_capybara_redirect("/adminrequestaccount")
      expect(page).to have_content "Request sent!"
    end
  end

  context "When invalid email is entered: email exists in AdminEmailRequest database" do
    it "Sends the request" do
      visit "/adminrequestaccount"
      fill_in "admin_email_request", with: "adminrequestfail@test.com"
      click_on "Submit"

      assert_capybara_redirect("/adminrequestaccount")
      expect(page).to have_content "This email has already been requested!"
    end
  end

  context "When invalid email is entered: email exists in User database" do
    it "Sends the request" do
      visit "/adminrequestaccount"
      fill_in "admin_email_request", with: "admin1@test.com"
      click_on "Submit"

      assert_capybara_redirect("/adminrequestaccount")
      expect(page).to have_content "This email has been used"
    end
  end
end
