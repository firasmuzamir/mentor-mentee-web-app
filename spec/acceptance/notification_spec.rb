require "rspec"

RSpec.describe "Notification Page" do
  it "Contains the expected content" do
    visit "/login"
    fill_in "email", with: "mentee@test.com"
    fill_in "password", with: "mentee1"
    click_on "Submit"

    visit "/notifications"
    expect(page).to have_content "Notifications" # Page header
    # Expect notifications from db
    expect(page).to have_content "You have successfully signed up"
    expect(page).to have_content "You've got a match!"
  end

  it "Can delete a notification" do
    visit "/login"
    fill_in "email", with: "mentee@test.com"
    fill_in "password", with: "mentee1"
    click_on "Submit"

    visit "/notifications"
    within '#notify-container' do
      # Multiple buttons, so just take the first one
      assert_record_deleted(Notification) do
        first('button[type="submit"]').click
      end
    end
    expect(page).to have_no_content "You have successfully signed up"
  end

  it "Adding match shows notification" do
    visit "/login"
    fill_in "email", with: "mentee5@test.com"
    fill_in "password", with: "mentee5"
    click_on "Submit"

    notif_count = 0
    visit "/notifications"
    within '#notify-container' do
      # Count notification elements
      notif_count = all('button[type="submit"]').length
    end

    MatchingRequest.confirm_request(5, 8)
    visit "/notifications" # Refresh page

    within '#notify-container' do
      # Count notification elements again
      expect(all('button[type="submit"]').length).to eq(notif_count + 1)
    end
    expect(page).to have_content "You've got a match!"
  end

  it "Adding match requuest shows notification to mentor" do
    visit "/login"
    fill_in "email", with: "mentor@test.com"
    fill_in "password", with: "mentor1"
    click_on "Submit"

    notif_count = 0
    visit "/notifications"
    within '#notify-container' do
      # Count notification elements
      notif_count = all('button[type="submit"]').length
    end

    MatchingRequest.create_match_request(3, 7, 'Please Match with me :)')
    visit "/notifications" # Refresh page

    within '#notify-container' do
      # Count notification elements again
      expect(all('button[type="submit"]').length).to eq(notif_count + 1)
    end
    expect(page).to have_content "A user has applied to be your mentee!"
  end
end
