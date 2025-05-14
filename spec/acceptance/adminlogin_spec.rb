require "rspec"

RSpec.describe "Admin Login Page" do
  context "When valid admin details are entered for the first time" do
    it "Authenticates the user" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      assert_capybara_redirect("/adminchangepassword")
    end
  end

  context "When invalid email is entered" do
    it "Displays an error" do
      visit "/adminlogin"
      fill_in "email", with: "admindoesnotexist@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      expect(page).to have_content "Login error: Incorrect Email, User not found"
    end
  end

  context "When invalid password is entered" do
    it "Displays an error" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "wrongpassword"
      click_on "Submit"

      expect(page).to have_content "Login error: Incorrect Password, Inauthenticated"
    end
  end

  context "When valid admin details are entered for the second time" do
    it "Authenticates the user" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      assert_capybara_redirect("/adminchangepassword")

      visit "/adminchangepassword"
      fill_in "new_password", with: "Password123!"
      fill_in "confirm_new_password", with: "Password123!"
      click_on "Submit"

      assert_capybara_redirect("/admin_dashboard")

      click_on "logout-btn"
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "Password123!"
      click_on "Submit"

      assert_capybara_redirect("/admin_dashboard")
    end
  end
end
