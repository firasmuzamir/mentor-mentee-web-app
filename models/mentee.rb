class Mentee < Sequel::Model(:mentees)
  one_to_one :user # Each one mentee is one user
  many_to_one :matching_request # There can be many matching requests for one mentee
  one_to_one :matched_user # One mentee is matched with one mentor
  one_to_one :waiting_user # Each waiting user is one mentee
end
