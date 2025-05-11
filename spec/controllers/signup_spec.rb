require "rspec"

RSpec.describe "Signup" do
  describe 'POST /signup' do
    context 'when user enters valid mentee credentials' do
      it 'creates a new mentee user and redirects to login page' do
        # "on" is the value emitted by a checkbox
        assert_record_created(User) do
          post '/signup',
               { email: "mentee7@test.com", password: "Mentee7!!", confirm_password: "Mentee7!!", terms: "on" }
        end

        assert_record_created(Mentee) do
          post '/signup',
               { email: "mentee8@test.com", password: "Mentee8!!", confirm_password: "Mentee8!!", terms: "on" }
        end

        assert_redirect("login")
      end

      it 'sends a notification' do
        assert_record_created(Notification) do
          post '/signup',
               { email: "mentee7@test.com", password: "Mentee7!!", confirm_password: "Mentee7!!", terms: "on" }
        end
      end
    end

    context 'when user enters valid mentor credentials' do
      it 'creates a new mentor user and redirects to login page' do
        assert_record_created(User) do
          post '/signup',
               { email: "mentor3@test.com", password: "Mentor3!!", confirm_password: "Mentor3!!", mentor: "on",
                 terms: "on" }
        end

        assert_record_created(Mentor) do
          post '/signup',
               { email: "mentor4@test.com", password: "Mentor4!!", confirm_password: "Mentor4!!", mentor: "on",
                 terms: "on" }
        end

        assert_redirect("login")
      end

      it 'sends a notification' do
        assert_record_created(Notification) do
          post '/signup',
               { email: "mentee7@test.com", password: "Mentee7!!", confirm_password: "Mentee7!!", terms: "on" }
        end
      end
    end

    context 'when user passwords do not match' do
      it 'does not set register new user' do
        assert_no_record_created(User) do
          post '/signup',
               { email: "mentor3@test.com", password: "Mentor3!!", confirm_password: "different", terms: "on" }
        end

        assert_no_record_created(Mentor) do
          post '/signup',
               { email: "mentor3@test.com", password: "Mentor3!!", confirm_password: "different", terms: "on" }
        end
      end
    end

    context 'when user does not agree to terms' do
      it 'does not register new user' do
        assert_no_record_created(User) do
          post '/signup', { email: "mentor3@test.com", password: "Mentor3!!", confirm_password: "Mentor3!!" }
        end

        assert_no_record_created(Mentor) do
          post '/signup', { email: "mentor3@test.com", password: "Mentor3!!", confirm_password: "Mentor3!!" }
        end
      end
    end
  end
end
