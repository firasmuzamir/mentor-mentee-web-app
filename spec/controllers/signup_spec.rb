require "rspec"

RSpec.describe "Signup" do
  describe 'POST /signup' do
    context 'when user enters valid mentee credentials' do
      it 'creates a new mentee user and redirects to login page' do
        # "on" is the value emitted by a checkbox
        assert_record_created(User) do
          post '/signup',
               { email: "mentee7@test.com", username: "MenteeSeven", password: "Mentee7!!",
                 confirm_password: "Mentee7!!", terms: "on" }
        end

        assert_record_created(Mentee) do
          post '/signup',
               { email: "mentee8@test.com", username: "MenteeEight", password: "Mentee8!!",
                 confirm_password: "Mentee8!!", terms: "on" }
        end

        assert_redirect("login")
      end

      it 'sends a notification' do
        assert_record_created(Notification) do
          post '/signup',
               { email: "mentee7@test.com", username: "MenteeSeven", password: "Mentee7!!",
                 confirm_password: "Mentee7!!", terms: "on" }
        end
      end
    end

    context 'when user enters valid mentor credentials' do
      it 'creates a new mentor user and redirects to login page' do
        assert_record_created(User) do
          post '/signup',
               { email: "mentor3@test.com", username: "MentorThree", password: "Mentor3!!", confirm_password: "Mentor3!!", mentor: "on",
                 terms: "on" }
        end

        assert_record_created(Mentor) do
          post '/signup',
               { email: "mentor4@test.com", username: "MentorFour", password: "Mentor4!!", confirm_password: "Mentor4!!", mentor: "on",
                 terms: "on" }
        end

        assert_redirect("login")
      end

      it 'sends a notification' do
        assert_record_created(Notification) do
          post '/signup',
               { email: "mentee7@test.com", username: "MenteeSeven", password: "Mentee7!!",
                 confirm_password: "Mentee7!!", terms: "on" }
        end
      end
    end

    context 'when user passwords do not match' do
      it 'does not set register new user' do
        assert_no_record_created(User) do
          post '/signup',
               { email: "mentor3@test.com", username: "MentorThree", password: "Mentor3!!",
                 confirm_password: "different",  mentor: "on", terms: "on" }
        end

        assert_no_record_created(Mentor) do
          post '/signup',
               { email: "mentor3@test.com", username: "MentorThree", password: "Mentor3!!",
                 confirm_password: "different",  mentor: "on", terms: "on" }
        end
      end
    end

    context 'when user password is not strong enough' do
      it 'does not set register new user' do
        assert_no_record_created(User) do
          post '/signup',
               { email: "mentor3test", username: "MentorThree", password: "insecure", confirm_password: "insecure",
                 mentor: "on", terms: "on" }
        end

        assert_no_record_created(Mentor) do
          post '/signup',
               { email: "mentor3test", username: "MentorThree", password: "insecure", confirm_password: "insecure",
                 mentor: "on", terms: "on" }
        end
      end
    end

    context 'when email is invalid format' do
      it 'does not set register new user' do
        assert_no_record_created(User) do
          post '/signup',
               { email: "mentor3test", username: "MentorThree", password: "Mentor3!!", confirm_password: "Mentor3!!",
                 mentor: "on", terms: "on" }
        end

        assert_no_record_created(Mentor) do
          post '/signup',
               { email: "mentor3test", username: "MentorThree", password: "Mentor3!!", confirm_password: "Mentor3!!",
                 mentor: "on", terms: "on" }
        end
      end
    end

    context 'when display name is invalid format' do
      it 'does not set register new user' do
        assert_no_record_created(User) do
          post '/signup',
               { email: "mentor3@test.com", username: "my_username", password: "Mentor3!!",
                 confirm_password: "Mentor3!!", mentor: "on", terms: "on" }
        end

        assert_no_record_created(Mentor) do
          post '/signup',
               { email: "mentor3@test.com", username: "my_username", password: "Mentor3!!",
                 confirm_password: "Mentor3!!", mentor: "on", terms: "on" }
        end
      end
    end

    context 'when user does not agree to terms' do
      it 'does not register new user' do
        assert_no_record_created(User) do
          post '/signup',
               { email: "mentor3@test.com", password: "Mentor3!!", confirm_password: "Mentor3!!", mentor: "on" }
        end

        assert_no_record_created(Mentor) do
          post '/signup',
               { email: "mentor3@test.com", password: "Mentor3!!", confirm_password: "Mentor3!!", mentor: "on" }
        end
      end
    end
  end
end
