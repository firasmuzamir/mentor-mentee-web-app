require "time_difference"

class CredentialError < StandardError; end

class Admin < Sequel::Model(:admins)
  include Validation
  extend Validation

  # Associations:
  one_to_one :user # Each admin is one user

  def self.email_exists?(email)
    return false if email.nil?
    return false if Admin[email].nil?

    true # all checks are ok - the email exists
  end

  def self.authenticate(email, password)
    user = User.authenticate(email, password) # Will error if inauthenticated
    Admin.with_pk(user.id)
  end
end
