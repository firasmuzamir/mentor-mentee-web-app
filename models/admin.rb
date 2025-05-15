require "time_difference"

class CredentialError < StandardError; end

# An Admin references a User, and currently doesn't contain any other fields
class Admin < Sequel::Model(:admins)
  include Validation
  extend Validation
  include Auth
  extend Auth

  # Associations:
  one_to_one :user # Each admin is one user

  # This can be refactored to use the User.email_exists? method with some additional modifications
  def self.email_exists?(email)
    return false if email.nil?
    # Selects users with matching email then checks if they are admins
    return false if Admin.where(id: User.where(email: email).select(:id)).empty?

    true # all checks are ok - the email exists
  end

  def self.authenticate(email, password)
    user = User.authenticate(email, password) # Will error if inauthenticated
    Admin.with_pk(user.id)
  end

  def password_same?(new_password)
    return true if hash_password(new_password) == user.password

    false
  end

  # new method just to avoid chaos
  def self.email_exists2?(email)
    return false if email.nil? || email.strip.empty?

    DB[:users].where(email: email.strip).any?
  end
end
