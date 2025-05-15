require "rspec"

RSpec.feature "Notification Page" do
  scenario "Contains the expected content" do
    sign_in_mentee(1)

    visit "/notifications"
    expect(page).to have_content "Notifications" # Page header
    # Expect notifications from db
    expect(page).to have_content "You have successfully signed up"
    expect(page).to have_content "You've got a match!"
  end

  scenario "Can delete a notification" do
    sign_in_mentee(1)

    visit "/notifications"
    within '#notify-container' do
      # Multiple buttons, so just take the first one
      assert_record_deleted(Notification) do
        first('button[type="submit"]').click
      end
    end
    expect(page).to have_no_content "You have successfully signed up"
  end

  scenario "Adding match shows notification" do
    sign_in_mentee(5)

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

  scenario "Adding match requuest shows notification to mentor" do
    sign_in_mentor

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
