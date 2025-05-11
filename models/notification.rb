require "time_difference"
include Validation

class Notification < Sequel::Model(:notifications)
  def self.send_notif(user_id, notif_type)
    raise NotFoundError if User.where(id: user_id).empty?
    raise NotFoundError if NotificationType.where(notify_type: notif_type).empty?

    notif = Notification.new
    notif.date = Time.now.strftime('%Y-%m-%d')
    notif.notification_type = notif_type
    notif.user_id = user_id
    notif.save_changes
  end

  def self.send_matched_notif(user_id)
    notif_type = User.with_pk!(user_id).mentee? ? 6 : 7
    send_notif(user_id, notif_type)
  end

  def self.send_signed_up_notif(user_id)
    send_notif(user_id, 2)
  end

  def self.delete_notif(notif_id)
    raise NotFoundError if Notification.where(id: notif_id).empty?
    notif = Notification.with_pk!(notif_id)
    notif.destroy
  end
end
