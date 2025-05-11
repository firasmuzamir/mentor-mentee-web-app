require 'date'
require "time_difference"

class CredentialError < StandardError; end

class User < Sequel::Model
  include Validation
  extend Validation
  include Auth
  extend Auth

  # Associations
  one_to_one :admin # One user can be one admin
  one_to_one :mentee, key: :id # One user can be one mentee
  one_to_one :mentor # One user can be one mentor
  one_to_many :flags # One user can be flagged multiple times
  one_to_many :reported_users # One user can be reported multiple times

  # User model
  # TODO! Other models might benefit from mocking?
  # TODO! Otherwise, remove this and use real records in tests instead
  def self.mock
    user = User.new
    user.id = 1
    user.email = "test@sheffield.ac.uk"
    user.display_name = "Test"
    user.password = hash_password("Sinatra")
    user.dob = "01-01-2000"
    user.profile_image = nil
    user.user_type = 1
    user.bio = "bio goes here"

    user
  end

  # TODO! Record exists helper
  def self.email_exists?(email)
    return false if email.nil?
    return false if User.where(email: email).empty?

    true # all checks are ok - the email exists
  end

  def self.valid_password?(password)
    return false if password.length < 8 # length
    return false unless password =~ /[a-z]/ # lowercase
    return false unless password =~ /[A-Z]/ # uppercase
    return false unless password =~ /[0-9]/ # any number
    return false unless password =~ /[!@#$%^&*]/ # special character

    true # all requirements are met so password allowed
  end

  # These are hardcoded to pass tests, would need to be a foreign key lookup
  # This makes me wonder if having a user_types table to simply store 2 strings is worth it?
  def mentee?
    UserType.with_pk!(user_type).type_name == 'Mentee'
  end

  def mentor?
    UserType.with_pk!(user_type).type_name == 'Mentor'
  end

  def is_admin?
    user_type == 2
  end

  # Helper method to query all mentees
  def self.all_mentees
    User.where(user_type: 1).all
  end

  # Helper method to query all mentors
  def self.all_mentors
    User.where(user_type: 0).all
  end

  # Helper method to query all admins
  def self.admins
    User.where(user_type: 2).all
  end

  def notifications
    Notification.where(user_id: id)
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
    return nil if dob.nil?

    date_of_birth = Date.strptime(dob, "%d-%m-%Y")
    TimeDifference.between(date_of_birth, Date.today).in_years.floor
  end

  # Adjoin the fields of foreign types to its associated user
  def self.from_mentee(mentee)
    User.join(:mentees, id: mentee.id).with_pk(mentee.id)
  end

  def self.from_mentor(mentor)
    User.join(:mentors, id: mentor.id).with_pk(mentor.id)
  end

  def self.from_admin(admin)
    User.join(:admins, id: admin.id).with_pk(admin.id)
  end

  def password_same?(new_password)
    return true if hash_password(new_password) == password

    false
  end
end
