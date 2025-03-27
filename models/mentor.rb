class Mentor < Sequel::Model(:mentors)
  one_to_one :user # Each one mentor is one user
  many_to_one :matching_request # There can be many matching requests for one mentor
  many_to_one :matched_user # Many mentees can be matched with one mentor
end
