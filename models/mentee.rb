# A Mentee references a User, but also stores the mentees personal goals
class Mentee < Sequel::Model(:mentees)
  one_to_one :user, key: :id # Each one mentee is one user
  one_to_many :matching_requests, key: :id # One mentee can make many matching requests
  one_to_one :matched_user, key: :id # One mentee is matched with one mentor
  one_to_one :waiting_user, key: :id # Each mentee is on the waiting list once

  def self.from_user(user)
    Mentee.where(id: user.id).first
  end

  def mentor
    # TODO! Nil unwrapping?
    match = MatchedUser.where(mentee_id: id).first
    if match.nil?
      nil
    else
      Mentor.where(id: match.mentor_id).first
    end
  end

  def self.waiting_list
    Mentee.where(id: WaitingUser.select(:id)).all
  end

  # TODO! Record exists helper
  def on_wl?
    !WaitingUser.where(id: id).empty?
  end

  def application_message_for_mentor(mentor)
    request = MatchingRequest.where(mentee_id: id, mentor_id: mentor.id).first

    if request.nil?
      "N/A" # If no application message exists
    else
      request.application_message
    end
  end
end
