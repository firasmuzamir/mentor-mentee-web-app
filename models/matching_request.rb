# A request to match 2 users, can be promoted to a MatchedUser
class MatchingRequest < Sequel::Model(:matching_requests)
  many_to_one :mentor # Many matching requests can be for one mentor
  many_to_one :mentee # Many matching requests can be from one mentee

  include Util
  extend Util

  def self.create_match_request(mentee_id, mentor_id, message)
    if MatchedUser.where(mentee_id: mentee_id, mentor_id: mentor_id).empty?
      request = MatchingRequest.new
      request.mentee_id = mentee_id
      request.mentor_id = mentor_id
      request.application_message = message
      request.save_changes

      Notification.send_notif(mentor_id, 5)
    else
      raise DuplicateError,
            "A confirmed match already exists for the mentee with id: #{mentee_id}, and mentor with id: #{mentor_id}"
    end
  end

  # TODO! helper for record existing
  def self.request_exists(mentee_id, mentor_id)
    record_exists(MatchingRequest, { mentee_id: mentee_id, mentor_id: mentor_id })
  end

  def self.confirm_request(mentee_id, mentor_id)
    request = MatchingRequest.where(mentee_id: mentee_id, mentor_id: mentor_id).first
    if request.nil?
      raise NotFoundError,
            "Request not found for mentee with id: #{mentee_id}, and mentor with id: #{mentor_id}"
    end

    MatchedUser.create_match(mentee_id, request.mentor_id)
    all_requests = MatchingRequest.where(mentee_id: mentee_id)
    all_requests.destroy
  end
end
