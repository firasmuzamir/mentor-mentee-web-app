require "rspec"

RSpec.describe "Redirection" do
  describe 'GET Index' do
    context 'when user is logged in' do
      it 'redirects to profile page' do
        # Mock a logged in user
        get '/', {}, { 'rack.session' => { user: User.with_pk!(1) } }
        assert_redirect("profile")
      end
    end

    context 'when user is not logged in' do
      it 'redirects to home page' do
        get '/'
        assert_redirect("home")
      end
    end
  end

  describe 'While not logged in' do
    context 'when getting the profile page' do
      it 'redirects to home page' do
        get '/profile'
        assert_redirect("home")
      end
    end

    context 'when getting the matching page' do
      it 'redirects to home page' do
        get '/matching'
        assert_redirect("home")
      end
    end

    context 'when getting the my_mentees page' do
      it 'redirects to home page' do
        get '/matching/my_mentees'
        assert_redirect("home")
      end
    end

    context 'when getting the notification page' do
      it 'redirects to home page' do
        get '/notifications'
        assert_redirect("home")
      end
    end
  end
end
