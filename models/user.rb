class User < Sequel::Model
  # User model
  def self.mock
    user = User.new
    user.email = "test@sheffield.ac.uk"
    user.display_name = "Test"
    user.password = "Sinatra"
    user.dob = "01/01/2000"
    user.user_type = "mentee"
    user.bio = ""

    user
  end

  # Throws an error if not authorised, and this is caught in the login_controller
  def self.authenticate(email, password)
    user = where(email: email).first
    puts user.inspect # Debug user
    return user if password == user.password

    raise CredentialError, "Incorrect Password, Inauthenticated"
  end
end
