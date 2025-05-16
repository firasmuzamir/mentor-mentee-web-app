require "rspec"

RSpec.feature "Admin Change Password" do
  before do
    # Login to admin account before each test
    sign_in_admin
  end

  context "When valid email is entered, but new password is the same as old password" do
    scenario "Sends the request" do
      visit "/adminchangepassword"
      fill_in "new_password", with: "admin1"
      fill_in "confirm_new_password", with: "admin1"
      click_on "Submit"

      expect(page).to have_content "New password must be different from the current password."
    end
  end

  context "When valid email is entered, but new password is not secure enough" do
    scenario "Sends the request" do
      visit "/adminchangepassword"
      fill_in "new_password", with: "insecure"
      fill_in "confirm_new_password", with: "insecure"
      click_on "Submit"

      expect(page).to have_content "Passwords need 8+ characters, an uppercase and lowercase letter, a number, and one of these '!@\#$%^&*' special characters"
    end
  end

  context "When valid email is entered, and valid password entered" do
    scenario "Sends the request" do
      visit "/adminchangepassword"
      fill_in "new_password", with: "Password123!"
      fill_in "confirm_new_password", with: "Password123!"
      click_on "Submit"

      assert_capybara_redirect("/admin-dashboard")
      admin = Admin.with_pk!(9)
      expect(admin.login_first_time).to eq(0)
    end
  end

  context "When valid email is entered, but passwords do not match" do
    scenario "Sends the request" do
      visit "/adminchangepassword"
      fill_in "new_password", with: "newpassword"
      fill_in "confirm_new_password", with: "passwordnothesame"
      click_on "Submit"

      expect(page).to have_content "Passwords do not match."
    end
  end
end
