# A request to match a mentee with a mentor, can be promoted to a MatchedUser by confirming it
class MatchingRequest < Sequel::Model(:matching_requests)
  many_to_one :mentor # Many matching requests can be for one mentor
  many_to_one :mentee # Many matching requests can be from one mentee

  include Util
  extend Util

  def self.create_match_request(mentee_id, mentor_id, message)
    if record_exists(
      MatchedUser, { mentee_id: mentee_id, mentor_id: mentor_id }
    )
      raise DuplicateError,
            "A confirmed match already exists for the mentee with id: #{mentee_id}, and mentor with id: #{mentor_id}"
    end
    if record_exists(
      MatchingRequest, { mentee_id: mentee_id, mentor_id: mentor_id }
    )
      raise DuplicateError,
            "A match request already exists for the mentee with id: #{mentee_id}, and mentor with id: #{mentor_id}"
    end

    # TODO! should this throw a NotFound error instead of just a Sequel error
    request = MatchingRequest.new
    request.mentee_id = mentee_id
    request.mentor_id = mentor_id
    request.application_message = message
    request.save_changes

    Notification.send_notif(mentor_id, 5)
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

    mentor = Mentor.with_pk!(mentor_id)
    if mentor.max_mentees_reached?
      # The requests to a mentor which has become unavailable need to be removed
      requests_now_unavailable = MatchingRequest.where(mentor_id: mentor_id)
      requests_now_unavailable.each do |request|
        # Send the notification that a mentor you requested to match with is now unavailable
        Notification.send_notif(request.mentee_id, 8)
      end
    end

    # Destroy all requests once a user becomes matched
    all_requests = MatchingRequest.where(mentee_id: mentee_id)
    all_requests.destroy
  end
end
