# Encapsulates data required to display a notifications
# Some fields are omitted, but id is required for the delete button
NotifData = Struct.new('NotifData', :id, :notification_text, :image_url, :date)

# Depends on setup.sql, so may need updating
# TODO! should we add a field to notification type to categorise them?
NOTIF_IMAGES = {
  [1, 2] => "profile_outline.png",
  [3, 4] => "flag_outline.png",
  [5, 6, 7, 13] => "heart_outline.png",
  [8, 9, 10, 11, 12] => "broken_outline.png"
}

def lookup_image(notification_type)
  NOTIF_IMAGES.find { |keys, _| keys.include?(notification_type) }&.last
end

get "/notifications" do
  check_login
  @title = "Notifications"
  # Build the list of data
  @notifications = session[:user].notifications.map do |notif|
    NotifData.new(notif.id, NotificationType.with_pk!(notif.notification_type).notify_description,
                  lookup_image(notif.notification_type), notif.date)
  end
  erb :notifications
end
