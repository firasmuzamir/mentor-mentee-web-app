# References a User who is on the waiting list
class WaitingUser < Sequel::Model(:waiting_users)
  one_to_one :mentee, key: :id # One waiting user is one mentee

  def self.get_mentees
    Mentee.where(id: WaitingUser.select(:id)).all
  end

  def self.take_on(mentee_id, mentor_id)
    user_waiting = WaitingUser.where(id: mentee_id).first
    raise NotFoundError, "Waiting User not found for mentee_id #{mentee_id}" if user_waiting.nil?

    MatchedUser.create_match(mentee_id, mentor_id)
    user_waiting.destroy
  end
end
