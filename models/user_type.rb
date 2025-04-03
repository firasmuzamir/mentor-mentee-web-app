class UserType < Sequel::Model(:user_types)
  one_to_one :user, key: :user_type # Each one user has one user type
end
