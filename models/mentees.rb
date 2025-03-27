class Mentee < Sequel::Model(:mentees)
  one_to_one :user # Each one mentee is one user
  one_to_many :matching_requests # One mentee can have many matching requests
  one_to_one :matched_user # One mentee is matched with one mentor
  one_to_one :waiting_user # Each waiting user is one mentee
end
