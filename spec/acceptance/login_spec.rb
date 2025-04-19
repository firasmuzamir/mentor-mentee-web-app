require "rspec"

RSpec.describe "Login Page" do
  context "When valid mentee details are entered" do
    it "Authenticates the user" do
      visit "/login"
      fill_in "email", with: "mentee@test.com"
      fill_in "password", with: "mentee1"
      click_on "Submit"

      assert_capybara_redirect("/profile")
      expect(page).to have_content "mentee1" # user display name
      expect(page).to have_content "Hi, I'm mentee1 and this is some information about me" # Mock user bio
    end
  end

  context "When valid mentor details are entered" do
    it "Authenticates the user" do
      visit "/login"
      fill_in "email", with: "mentor@test.com"
      fill_in "password", with: "mentor1"
      click_on "Submit"

      assert_capybara_redirect("/profile")
      expect(page).to have_content "mentor1" # Mock user display name
      expect(page).to have_content "This is a bio for mentor1, some different information" # Mock user bio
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
      fill_in "email", with: "mentee@test.com"
      fill_in "password", with: "WrongPass"
      click_on "Submit"

      expect(page).to have_content "Login error: Incorrect Password, Inauthenticated"
    end
  end
end
