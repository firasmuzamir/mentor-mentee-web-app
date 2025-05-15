require "spec_helper"

RSpec.describe "Admin Dashboard Page" do
  context "when logged in as admin" do
    before do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"
    end

    context "when viewing reported users" do
      it "displays reported users email" do
        visit "/admin-dashboard"
        expect(page).to have_content("mentee@test.com")
      end

      it "displays reported users display name" do
        visit "/admin-dashboard"
        expect(page).to have_content("mentee1")
      end

      it "displays reported users user type" do
        visit "/admin-dashboard"
        expect(page).to have_content("Mentee")
      end

      it "displays reported users report reason" do
        visit "/admin-dashboard"
        expect(page).to have_content("inappropriate behavior")
      end

      it "displays reported users issued report date" do
        visit "/admin-dashboard"
        expect(page).to have_content("03-12-2025")
      end

      it "shows flag user button" do
        visit "/admin-dashboard"
        expect(page).to have_button("Flag User")
      end

      it "shows flag reason textbox" do
        visit "/admin-dashboard"
        expect(page).to have_field("flag_reason", type: "text")
      end
    end

    context "when no reason entered for flag" do
      it "shows error" do
        visit "/admin-dashboard"
        first(".flag-textbox").fill_in(with: "")
        first(".flag-button").click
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
