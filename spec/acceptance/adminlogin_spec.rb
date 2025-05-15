require "rspec"

RSpec.feature "Admin Login Page" do
  context "When valid admin details are entered for the first time" do
    scenario "Authenticates the user" do
      admin = Admin.with_pk!(9)
      admin.login_first_time = 1
      admin.save_changes

      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      assert_capybara_redirect("/adminchangepassword")
    end
  end

  context "When invalid email is entered" do
    scenario "Displays an error" do
      visit "/adminlogin"
      fill_in "email", with: "admindoesnotexist@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      expect(page).to have_content "Login error: Incorrect Email, User not found"
    end
  end

  context "When invalid password is entered" do
    scenario "Displays an error" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "wrongpassword"
      click_on "Submit"

      expect(page).to have_content "Login error: Incorrect Password, Inauthenticated"
    end
  end

  context "When trying directly to access admin changepassword page but logged out" do
    scenario "redirects to adminlogin" do
      visit "/adminchangepassword"
      assert_capybara_redirect("/adminlogin")
    end
  end

  context "When trying directly to access create admin page but logged out" do
    scenario "redirects to adminlogin" do
      visit "/admincreation"
      assert_capybara_redirect("/adminlogin")
    end
  end
end
