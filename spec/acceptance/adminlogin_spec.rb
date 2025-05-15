require "rspec"

RSpec.describe "Admin Login Page" do
  context "When valid admin details are entered" do
    it "Authenticates the user" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      assert_capybara_redirect("/admin-dashboard")
      expect(page).to have_content "admin1" # user display name
      expect(page).to have_content "admin@test.com" # User email is displayed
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
end
