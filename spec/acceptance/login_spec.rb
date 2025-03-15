require "rspec"

RSpec.describe "Login Page" do
  context "When valid details are entered" do
    it "Authenticates the user" do
      visit "/login"
      fill_in "email", with: "test@sheffield.ac.uk"
      fill_in "password", with: "Sinatra"
      click_on "Submit"

      assert_capybara_redirect("/profile")
      expect(page).to have_content "Test" # Mock user display name
      expect(page).to have_content "bio goes here" # Mock user bio
    end
  end

  context "When invalid email is entered" do
    it "Displays an error" do
      visit "/login"
      fill_in "email", with: "unknown@mystery.com"
      fill_in "password", with: "Irrelevant"
      click_on "Submit"

      expect(page).to have_content "Login error: Incorrect Email, User not found"
    end
  end

  context "When invalid password is entered" do
    it "Displays an error" do
      visit "/login"
      fill_in "email", with: "test@sheffield.ac.uk"
      fill_in "password", with: "WrongPass"
      click_on "Submit"

      expect(page).to have_content "Login error: Incorrect Password, Inauthenticated"
    end
  end
end
