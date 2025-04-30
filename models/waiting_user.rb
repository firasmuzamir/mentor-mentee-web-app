# References a User who is on the waiting list
class WaitingUser < Sequel::Model(:waiting_users)
  one_to_one :mentee, key: :id # One waiting user is one mentee
end
