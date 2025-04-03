class Mentor < Sequel::Model(:mentors)
  one_to_one :user, key: :id # Each one mentor is one user
  one_to_many :matching_requests, key: :id # One mentor can have many matching requests
  one_to_many :matched_users, key: :id # One mentor can match with many mentees
end
