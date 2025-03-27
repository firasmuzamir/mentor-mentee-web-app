require "time_difference"

class CredentialError < StandardError; end

class Admin < Sequel::Model(:admins)
  include Validation
  extend Validation

  # Associations:
  one_to_one :user, key: :id # Each admin is one user
  #

  def self.email_exists?(email)
    return false if email.nil?
    return false if Admin[email].nil?

    true # all checks are ok - the email exists
  end

  def load(params)
    # #self.email = params.fetch("email", "").strip
    self.display_name = params.fetch("display_name", "").strip
    self.password = params.fetch("password", "").strip
    self.profile_image = "public/images/blank_pfp.png" if profile_image.empty?
    self.user_type = params.fetch("user_type", "").strip
    self.bio = params.fetch("bio", "").strip
  end

  def self.authenticate(email, password)
    admin = where(email: email).first

    if admin.nil?
      raise CredentialError, "Incorrect Email, Admin not found"
    elsif password != admin.password
      raise CredentialError, "Incorrect Password, Inauthenticated"
    end

    admin
  end
end
