class MatchedUser < Sequel::Model(:matched_users)
  many_to_one :mentor, key: :mentor_id # Many matches can be made by one mentor
  one_to_one :mentee, key: %i[mentee_id mentor_id] # Only one match can be made by one mentee
end
