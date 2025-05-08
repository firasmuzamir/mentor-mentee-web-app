require "rspec"

RSpec.describe "Admin Change Password" do
  context "When trying directly to access admin changepassword page" do
    it "Types the URL" do
      visit "/adminchangepassword"
      assert_capybara_redirect("/adminlogin")
    end
  end

  context "When valid email is entered" do
    it "Sends the request" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      assert_capybara_redirect("/admin_dashboard")

      visit "/adminchangepassword"
      fill_in "new_password", with: "admin1"
      fill_in "confirm_new_password", with: "admin1"
      click_on "Submit"

      assert_capybara_redirect("/adminrequestaccount")
      expect(page).to have_content "New Password must be different from the current password"
    end
  end

  context "When valid email is entered" do
    it "Sends the request" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      assert_capybara_redirect("/admin_dashboard")

      visit "/adminchangepassword"
      fill_in "new_password", with: "newpassword"
      fill_in "confirm_new_password", with: "newpassword"
      click_on "Submit"

      assert_capybara_redirect("/adminrequestaccount")
      expect(page).to have_content "Password updated successfully!"
    end
  end

  context "When valid email is entered" do
    it "Sends the request" do
      it "Sends the request" do
        visit "/adminlogin"
        fill_in "email", with: "admin@test.com"
        fill_in "password", with: "admin1"
        click_on "Submit"
  
        assert_capybara_redirect("/admin_dashboard")
        
      visit "/adminchangepassword"
      fill_in "new_password", with: "newpassword"
      fill_in "confirm_new_password", with: "passwordnothesame"
      click_on "Submit"

      assert_capybara_redirect("/adminrequestaccount")
      expect(page).to have_content "Passwords do not match."
    end
  end
end
