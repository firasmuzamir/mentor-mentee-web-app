# Encapsulates data required to display a notifications
# Some fields are omitted, but id is required for the delete button
NotifData = Struct.new('NotifData', :id, :text, :second_text, :link, :image_url, :date)

# Depends on setup.sql, so may need updating
# TODO! should we add a field to notification type to categorise them?
NOTIF_IMAGES = {
  [1, 2] => "profile_outline.png",
  [3, 4] => "flag_outline.png",
  [5, 6, 7, 13] => "heart_outline.png",
  [8, 9, 10, 11, 12] => "broken_outline.png"
}.freeze

def lookup_image(notification_type)
  NOTIF_IMAGES.find { |keys, _| keys.include?(notification_type) }&.last
end

get "/notifications" do
  check_login
  @title = "Notifications"
  # Build the list of data
  # TODO! Create a constructor for this notif struct
  @notifications = session[:user].notifications.map do |notif|
    notif_type = NotificationType.with_pk!(notif.notification_type)
    NotifData.new(notif.id, notif_type.notify_description, notif_type.secondary_text,
                  notif_type.link, lookup_image(notif.notification_type), notif.date)
  end
  erb :notifications
end

post "/notifications/delete_notif" do
  notify_id = params["id"]

  Notification.delete_notif(notify_id)
  logger.info "Deleted a notification"
  redirect "/notifications"
end
