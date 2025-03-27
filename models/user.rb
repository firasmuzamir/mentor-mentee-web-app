require "time_difference"

class CredentialError < StandardError; end

class User < Sequel::Model
  include Validation
  extend Validation
  include Auth
  extend Auth

  # Associations
  one_to_one :user_type, key: :user_type # Each one user has one user type
  one_to_one :admin, key: :id # One user can be one admin
  one_to_one :mentee, key: :id # One user can be one mentee
  one_to_one :mentor, key: :id # One user can be one mentor
  one_to_many :flags, key: :id # One user can be flagged multiple times
  one_to_many :reported_users, key: :id # One user can be reported multiple times
  #

  # User model
  def self.mock
    user = User.new
    user.id = 1
    user.email = "test@sheffield.ac.uk"
    user.display_name = "Test"
    user.password = hash_password("Sinatra")
    user.dob = "01-01-2000"
    user.profile_image = nil
    user.user_type = "mentee"
    user.bio = "bio goes here"

    user
  end

  def self.email_exists?(email)
    return false if email.nil?
    return false if User[email].nil?

    true # all checks are ok - the email exists
  end

  def is_mentee?
    user_type == "mentee"
  end

  def is_mentor?
    user_type == "mentor"
  end

  def load(params)
    # #self.email = params.fetch("email", "").strip
    self.display_name = params.fetch("display_name", "").strip
    self.password = params.fetch("password", "").strip
    self.date_of_birth = params.fetch("date_of_birth", "").strip
    self.profile_image = params.fetch("profile_image", "").strip
    self.profile_image = "public/images/blank_pfp.png" if profile_image.empty?
    self.user_type = params.fetch("user_type", "").strip
    self.bio = params.fetch("bio", "").strip
  end

  # Throws an error if not authorised, and this is caught in the login_controller
  def self.authenticate(email, password)
    user = where(email: email).first

    hashed_pass = hash_password(password)

    if user.nil?
      raise CredentialError, "Incorrect Email, User not found"
    elsif hashed_pass != user.password
      raise CredentialError, "Incorrect Password, Inauthenticated"
    end

    user
  end

  def age
    date_of_birth = Date.strptime(dob, "%d-%m-%Y")
    TimeDifference.between(date_of_birth, Date.today).in_years.floor
  end
end
