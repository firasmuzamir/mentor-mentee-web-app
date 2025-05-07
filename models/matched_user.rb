# A confirmed match between a mentor and mentee
class MatchedUser < Sequel::Model(:matched_users)
  many_to_one :mentor, key: :mentor_id # Many matches can be made by one mentor
  one_to_one :mentee, key: %i[mentee_id mentor_id] # Only one match can be made by one mentee

  def self.create_match(mentee_id, mentor_id)
    return if !MatchedUser.where(mentee_id: mentee_id).empty? # Check to see if the mentee is already matched, also then covers this match already existing

    match = MatchedUser.new
    match.mentee_id = mentee_id
    match.mentor_id = mentor_id
    match.save_changes

    MatchingRequest.where(mentee_id: mentee_id).delete
    WaitingUser.where(id: mentee_id).delete
  end

  def self.match_exists(mentee_id, mentor_id)
    !MatchedUser.where(mentee_id: mentee_id, mentor_id: mentor_id).empty?
  end
end
