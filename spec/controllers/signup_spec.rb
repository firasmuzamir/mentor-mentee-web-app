require "rspec"

RSpec.describe "Signup" do
  describe 'POST /signup' do
    context 'when user enters valid mentee credentials' do
      it 'creates a new mentee user and redirects to login page' do
        start_user_length = User.all.length
        start_mentee_length = Mentee.all.length
        # "on" is the value emitted by a checkbox
        post '/signup', { email: "mentee7@test.com", password: "mentee7", confirm_password: "mentee7", terms: "on" }
        expect(User.all.length).to eq(start_user_length + 1)
        expect(Mentee.all.length).to eq(start_mentee_length + 1)
        assert_redirect("login")
      end
    end

    context 'when user enters valid mentor credentials' do
      it 'creates a new mentor user and redirects to login page' do
        start_user_length = User.all.length
        start_mentor_length = Mentor.all.length
        post '/signup',
             { email: "mentor3@test.com", password: "mentor3", confirm_password: "mentor3", mentor: "on",
               terms: "on" }
        expect(User.all.length).to eq(start_user_length + 1)
        expect(Mentor.all.length).to eq(start_mentor_length + 1)
        assert_redirect("login")
      end
    end

    context 'when user passwords do not match' do
      it 'does not set register new user' do
        start_length = User.all.length
        post '/signup', { email: "mentor3@test.com", password: "mentor3", confirm_password: "different", terms: "on" }
        expect(User.all.length).to eq(start_length)
      end
    end

    context 'when user does not agree to terms' do
      it 'does not register new user' do
        start_length = User.all.length
        post '/signup', { email: "mentor3@test.com", password: "mentor3", confirm_password: "mentor3" }
        expect(User.all.length).to eq(start_length)
      end
    end
  end
end
