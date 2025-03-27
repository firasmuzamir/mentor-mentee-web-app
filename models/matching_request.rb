class MatchingRequest < Sequel::Model(:matching_requests)
  many_to_one :mentor # Many matching requests can be for one mentor
  many_to_one :mentee # Many matching requests can be from one mentee
end
