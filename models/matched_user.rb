class MatchedUser < Sequel::Model(:matched_users)
  many_to_one :mentor # Many matches can be made by one mentor
  one_to_one :mentee # Only one match can be made by one mentee
end
