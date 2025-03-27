class Mentor < Sequel::Model(:mentors)
  one_to_one :user # Each one mentor is one user
  one_to_many :matching_requests # One mentor can have many matching requests
  one_to_many :matched_users # One mentor can have many mentees
end
