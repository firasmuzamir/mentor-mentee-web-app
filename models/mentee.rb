require 'date'
require "time_difference"

# A Mentee references a User, but also stores the mentees personal goals
class Mentee < Sequel::Model(:mentees)
  one_to_one :user, key: :id # Each one mentee is one user
  one_to_many :matching_requests, key: :id # One mentee can make many matching requests
  one_to_one :matched_user, key: :id # One mentee is matched with one mentor
  one_to_one :waiting_user, key: :id # Each mentee is on the waiting list once

  include Util
  extend Util

  def self.from_user(user)
    mentee = Mentee.where(id: user.id).first
    raise NotFoundError, "Mentee not found for user with id #{user.id}" if mentee.nil?

    mentee
  end

  def mentor
    match = MatchedUser.where(mentee_id: id).first
    # Perform query if match is not nil, otherwise return nil
    map_nil(match, &->(found_match) { Mentor.where(id: found_match.mentor_id).first })
  end

  def self.waiting_list
    Mentee.where(id: WaitingUser.select(:id)).all
  end

  def on_wl?
    record_exists(WaitingUser, { id: id })
  end

  def should_be_on_wl?
    return false if unmatched_since.nil?

    date = Date.strptime(unmatched_since, "%d-%m-%Y")
    weeks = TimeDifference.between(date, Date.today).in_weeks.floor

    weeks >= 1
  end

  def application_message_for_mentor(mentor)
    request = MatchingRequest.where(mentee_id: id, mentor_id: mentor.id).first
    unwrap_with(request, "N/A", &lambda(&:application_message))
  end
end
