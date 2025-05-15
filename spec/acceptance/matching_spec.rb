require "rspec"

RSpec.feature "Matching Page" do
  context "when signed in as a mentor" do
    scenario "displays the expected information for each page" do
      sign_in_mentor

      visit "/matching"
      expect(page).to have_content "User 6" # Left table and main display
      expect(page).to have_content "Background: " # Main user display

      click_on "waiting-button"
      expect(page).to have_content "User 3"
      expect(page).to have_content "User 4"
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
    scenario "displays the mentor" do
      sign_in_mentee(1)

      visit "/matching"
      expect(page).to have_content "mentor1"
      expect(page).to have_content "Email: " # Email field should be displayed for matches
    end
  end

  context "when signed in as a mentee on waiting list" do
    scenario "displays the mentor" do
      sign_in_mentee(3)

      visit "/matching"
      expect(page).to have_content "You are on the waiting list"
    end
  end

  context "when signed in as a mentee with pending matches" do
    scenario "displays the mentor" do
      sign_in_mentee(6)

      visit "/matching"
      expect(page).to have_content "User 7"
      expect(page).to have_content "User 8"
    end
  end
end
