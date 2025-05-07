require "rspec"

RSpec.describe "Notification Page" do
  it "Contains the expected content" do
    visit "/login"
    fill_in "email", with: "mentee@test.com"
    fill_in "password", with: "mentee1"
    click_on "Submit"

    visit "/notifications"
    expect(page).to have_content "Notifications"
    # TODO! Add correct notifications here to match setup script, once notification system works better
    # TODO! Add test for removing notification by button
  end
end
