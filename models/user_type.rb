class UserType < Sequel::Model(:user_types)
  one_to_one :user # Each one user has one user type
end
