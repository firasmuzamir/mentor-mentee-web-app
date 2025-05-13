# References a User who is on the waiting list
class WaitingUser < Sequel::Model(:waiting_users)
  one_to_one :mentee, key: :id # One waiting user is one mentee

  def self.mentees
    Mentee.where(id: WaitingUser.select(:id)).all
  end

  def self.create_waiting_user(mentee_id)
    if Mentee.where(id: mentee_id).first.nil?
      raise NotFoundError, "Could not find a mentee with id #{mentee_id}"
    elsif !MatchedUser.where(mentee_id: mentee_id).empty?
      raise DuplicateError, "A confirmed match already exists for the mentee with id: #{mentee_id}"
    end

    user = WaitingUser.new
    user.id = mentee_id
    user.save_changes

    user.mentee.update(unmatched_since: nil)
  end

  def self.take_on(mentee_id, mentor_id)
    user_waiting = WaitingUser.where(id: mentee_id).first
    raise NotFoundError, "Waiting User not found for mentee_id #{mentee_id}" if user_waiting.nil?

    MatchedUser.create_match(mentee_id, mentor_id)
    user_waiting.destroy
  end
end
