require "time_difference"

class User < Sequel::Model
  # User model
  def self.mock
    user = User.new
    user.email = "test@sheffield.ac.uk"
    user.display_name = "Test"
    user.password = "Sinatra"
    user.dob = "01/01/2000"
    user.user_type = "mentee"
    user.bio = "bio goes here"

    user
  end

  # Throws an error if not authorised, and this is caught in the login_controller
  def self.authenticate(email, password)
    user = where(email: email).first
    puts user.inspect # Debug user
    return user if password == user.password

    raise CredentialError, "Incorrect Password, Inauthenticated"
  end

  def age
    date_of_birth = Date.strptime(dob, "%d-%m-%Y")
    TimeDifference.between(date_of_birth, Date.today).in_years.floor
  end
end
