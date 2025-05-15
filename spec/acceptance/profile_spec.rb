require "spec_helper"

RSpec.describe "User profile" do
  context "when logged in as mentee"
  before do
    visit "/login"
    fill_in "email", with: "mentee@test.com"
    fill_in "password", with: "mentee1"
    click_on "Submit"
  end

  context "when viewing profile" do
    it "displays users display name" do
      visit "/profile"
      expect(page).to have_content("mentee1")
    end

    it "shows save button" do
      visit "/profile"
      expect(page).to have_button("Save")
    end

    it "shows save button" do
      visit "/profile"
      expect(page).to have_button("Save")
    end

    it "shows bio textbox" do
      visit "/profile"
      expect(page).to have_field("bio")
    end

    it "shows save button" do
      visit "/profile"
      expect(page).to have_button("Save")
    end
  end
end
