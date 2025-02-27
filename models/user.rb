class User < Sequel::Model
    # User model
    def user_type 
        if user_type == "mentee" then
            :Mentee
        elsif user_type == "mentor" then
            :Mentor
        else
            raise "ERROR! Corrupted record in user table is neither mentor or mentee"
        end
    end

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
end