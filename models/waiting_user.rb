class WaitingUser < Sequel::Model(:waiting_users)
  one_to_one :mentee # One waiting user is one mentee
end
