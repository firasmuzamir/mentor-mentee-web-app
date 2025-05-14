# A confirmed match between a mentor and mentee
class MatchedUser < Sequel::Model(:matched_users)
  many_to_one :mentor, key: :mentor_id # Many matches can be made by one mentor
  one_to_one :mentee, key: %i[mentee_id mentor_id] # Only one match can be made by one mentee

  include Util
  extend Util

  def self.create_match(mentee_id, mentor_id)
    match = MatchedUser.new
    match.mentee_id = mentee_id
    match.mentor_id = mentor_id
    match.save_changes

    Notification.send_matched_notif(mentee_id)
    Notification.send_matched_notif(mentor_id)
  end

  def self.match_exists(mentee_id, mentor_id)
    record_exists(MatchedUser, { mentee_id: mentee_id, mentor_id: mentor_id })
  end

  # Special function that runs when a record is deleted
  def after_destroy
    # Notif for end of semester withdrawal
    Notification.send_notif(mentee_id, 12)
    Notification.send_notif(mentor_id, 12)
  end

  def self.remove_all_matches
    MatchedUser.each(&:destroy)
  end
end
