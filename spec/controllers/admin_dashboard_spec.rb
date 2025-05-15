require "rspec"

RSpec.describe 'AdminDashboard' do
  describe 'GET /admin-dashboard' do
    context 'when admin is not logged in' do
      it 'redirects to admin login page' do
        get '/admin-dashboard'
        expect(last_response).to be_redirect
        expect(last_response.location).to end_with("/adminlogin")
      end
    end
  end

  describe 'POST /flag-account' do
    context 'when a reported user is flagged' do
      it 'adds the user to flags' do
        user = User.first(email: "mentee@test.com")
        post '/flag-account', { "user_id" => user.id, "flag_reason" => "inappropriate behavior" }

        flagged_user = Flag.where(id: user.id).first
        expect(flagged_user).not_to be_nil
      end

      it 'redirects to admin dashboard' do
        user = User.first(email: "mentee@test.com")
        post '/flag-account', { "user_id" => user.id, "flag_reason" => "inappropriate behavior" }

        expect(last_response).to be_redirect
        expect(last_response.location).to end_with("/admin-dashboard")
      end

      it 'deals with empty flag reason and redirects' do
        user = User.first(email: "mentee@test.com")
        allow_any_instance_of(Object).to receive(:valid_reason?).and_raise(ReasonError.new("reason not allowed"))
        post '/flag-account', { "user_id" => user.id, "flag_reason" => "invalid reason" }

        expect(last_response).to be_redirect
        expect(last_response.location).to end_with("/admin-dashboard")
      end
    end
  end

  describe 'GET /flagged-account' do
    context 'when admin is not logged in' do
      it 'redirects to admin login page' do
        get '/admin-dashboard'
        expect(last_response).to be_redirect
        expect(last_response.location).to end_with("/adminlogin")
      end
    end
  end

  describe 'POST /unflag-account' do
    context 'when a flagged user is unflagged' do
      it 'removes the user from flags' do
        user = User.first(email: "mentor@test.com")
        post '/unflag-account', { "user_id" => user.id }

        flagged = Flag.where(id: user.id).first
        expect(flagged).to be_nil
      end

      it 'redirects to flagged accounts page' do
        user = User.first(email: "mentor@test.com")
        post '/unflag-account', { "user_id" => user.id }

        expect(last_response).to be_redirect
        expect(last_response.location).to end_with("/flagged-account")
      end
    end
  end

  describe 'POST /delete-account' do
    context 'when a flagged user is deleted' do
      it 'removes the user from users' do
        user = User.first(email: "mentor@test.com")
        post '/delete-account', { "user_id" => user.id, "delete_reason" => "Rude to mentee" }

        flagged = Flag.where(id: user.id).first
        expect(flagged).to be_nil
      end

      it 'removes the user from flags' do
        user = User.first(email: "mentor@test.com")
        post '/delete-account', { "user_id" => user.id, "delete_reason" => "Rude to mentee" }

        users = User.where(id: user.id).first
        expect(users).to be_nil
      end

      it 'redirects to flagged accounts page' do
        user = User.first(email: "mentor@test.com")
        post '/delete-account', { "user_id" => user.id, "delete_reason" => "Rude to mentee" }

        expect(last_response).to be_redirect
        expect(last_response.location).to end_with("/flagged-account")
      end

      it 'deals with empty delete reason and redirects' do
        user = User.first(email: "mentor@test.com")
        allow_any_instance_of(Object).to receive(:valid_reason?).and_raise(ReasonError.new("reason not allowed"))
        post '/delete-account', { "user_id" => user.id, "delete_reason" => "invalid reason" }

        expect(last_response).to be_redirect
        expect(last_response.location).to end_with("/flagged-account")
      end
    end
  end
end
