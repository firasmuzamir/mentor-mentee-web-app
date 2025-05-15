require "spec_helper"

RSpec.describe "Flagged Accounts" do
  context "when logged in as admin" do
    before do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"
    end

    context "when viewing flagged users" do
      it "displays reported users email" do
        visit "/flagged-account"
        expect(page).to have_content("mentor@test.com")
      end

      it "displays flagged users display name" do
        visit "/flagged-account"
        expect(page).to have_content("mentor1")
      end

      it "displays flagged users user type" do
        visit "/flagged-account"
        expect(page).to have_content("Mentor")
      end

      it "displays flagged users flagged reason" do
        visit "/flagged-account"
        expect(page).to have_content("Rude to mentee")
      end

      it "displays flagged users issued flag date" do
        visit "/flagged-account"
        expect(page).to have_content("06-04-2025")
      end

      it "shows unflag user button" do
        visit "/flagged-account"
        expect(page).to have_button("Unflag User")
      end

      it "shows delete user button" do
        visit "/flagged-account"
        expect(page).to have_button("Delete User")
      end

      it "shows delete reason textbox" do
        visit "/flagged-account"
        expect(page).to have_field("delete_reason", type: "text")
      end
    end

    context "when no reason entered for deletion" do
      it "shows error" do
        visit "/flagged-account"
        first(".delete-textbox").fill_in(with: "")
        first(".delete-button").click
        expect(page).to have_content("Invalid reason: reason cannot be empty.")
      end
    end
  end

  context "when not logged in" do
    it "redirects to login page" do
      visit "/admin-dashboard"
      expect(page).to have_current_path("/adminlogin")
    end
  end
end
