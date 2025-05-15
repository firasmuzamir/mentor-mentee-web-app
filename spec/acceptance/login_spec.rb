require "rspec"

RSpec.feature "Login Page" do
  context "when valid mentee details are entered" do
    scenario "Authenticates the user" do
      sign_in_mentee(1)
      expect(page).to have_content "mentee1" # user display name
    end
  end

  context "when valid mentor details are entered" do
    scenario "Authenticates the user" do
      sign_in_mentor
      expect(page).to have_content "mentor1" # Mock user display name
    end
  end

  context "when invalid email is entered" do
    scenario "Displays an error" do
      visit "/login"
      fill_in "email", with: "unknown@mystery.com"
      fill_in "password", with: "Irrelevant"
      click_on "Submit"

      expect(page).to have_content "Login error: Incorrect Email, User not found"
    end
  end

  context "when invalid password is entered" do
    scenario "Displays an error" do
      visit "/login"
      fill_in "email", with: "mentee@test.com"
      fill_in "password", with: "WrongPass"
      click_on "Submit"

      expect(page).to have_content "Login error: Incorrect Password, Inauthenticated"
    end
  end
end
