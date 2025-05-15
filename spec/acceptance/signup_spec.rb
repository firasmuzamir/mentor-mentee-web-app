require "rspec"

RSpec.feature "Signup Page" do
  context "when valid details are entered" do
    scenario "adds a new mentee user" do
      visit "/signup"
      fill_in "email", with: "newuser@test.com"
      fill_in "username", with: "new_mentee123"
      fill_in "password", with: "Password123!"
      fill_in "confirm_password", with: "Password123!"
      check "terms"
      click_on "Submit"

      assert_capybara_redirect("/login")
      user = User.where(display_name: "new_mentee123").first
      expect(user).to be_present
      expect(user.mentee?).to be true
    end

    scenario "Adds a new mentor user" do
      visit "/signup"
      fill_in "email", with: "newuser1@test.com"
      fill_in "username", with: "new_mentor123"
      fill_in "password", with: "Password123!"
      fill_in "confirm_password", with: "Password123!"
      check "mentor"
      check "terms"
      click_on "Submit"

      assert_capybara_redirect("/login")
      user = User.where(display_name: "new_mentor123").first
      expect(user).to be_present
      expect(user.mentor?).to be true
    end
  end

  context "when mismatched passwords are entered" do
    scenario "displays an error" do
      visit "/signup"
      fill_in "email", with: "newuser@test.com"
      fill_in "username", with: "new_user123"
      fill_in "password", with: "Password123!"
      fill_in "confirm_password", with: "DifferentPassword1!"
      check "terms"
      click_on "Submit"

      expect(page).to have_content "Passwords do not match."
      expect(User.where(display_name: "new_user123")).not_to be_present
    end
  end
end
