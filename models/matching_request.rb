class MatchingRequest < Sequel::Model(:matching_requests)
  many_to_one :mentor, key: :mentor_id # Many matching requests can be for one mentor
  many_to_one :mentee, key: :mentee_id # Many matching requests can be from one mentee
end
