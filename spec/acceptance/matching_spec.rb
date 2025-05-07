require "rspec"

RSpec.describe "Matching Page" do
  context "when signed in as a mentor" do
    it "displays the expected information for each page" do
      visit "/login"
      fill_in "email", with: "mentor@test.com"
      fill_in "password", with: "mentor1"
      click_on "Submit"

      visit "/matching"
      expect(page).to have_content "User 6" # Left table and main display
      expect(page).to have_content "Background: " # Main user display

      click_on "waiting-button"
      expect(page).to have_content "User 3"
      expect(page).to have_content "User 4"
      expect(page).to have_content "User 5"
      expect(page).to have_content "Accept"
      expect(page).to have_content "Reject"
      expect(page).to have_content "Report"

      click_on "my-mentees-button"
      expect(page).to have_content "Email: " # Email field should be displayed for matches
      expect(page).to have_content "mentee1"
      expect(page).to have_content "mentee2"
      expect(page).to have_content "Withdraw"
      expect(page).to have_content "Report"
    end
  end

  context "when signed in as a mentee with a mentor" do
    it "displays the mentor" do
      visit "/login"
      fill_in "email", with: "mentee@test.com"
      fill_in "password", with: "mentee1"
      click_on "Submit"

      visit "/matching"
      expect(page).to have_content "mentor1"
      expect(page).to have_content "Email: " # Email field should be displayed for matches
    end
  end

  context "when signed in as a mentee on waiting list" do
    it "displays the mentor" do
      visit "/login"
      fill_in "email", with: "mentee3@test.com"
      fill_in "password", with: "mentee3"
      click_on "Submit"

      visit "/matching"
      expect(page).to have_content "You are on the waiting list"
    end
  end

  context "when signed in as a mentee with pending matches" do
    it "displays the mentor" do
      visit "/login"
      fill_in "email", with: "mentee6@test.com"
      fill_in "password", with: "mentee6"
      click_on "Submit"

      visit "/matching"
      expect(page).to have_content "User 7"
      expect(page).to have_content "User 8"
    end
  end
end
