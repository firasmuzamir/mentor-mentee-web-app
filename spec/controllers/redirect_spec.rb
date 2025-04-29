require "rspec"

RSpec.describe "Redirection" do
  describe 'GET Index' do
    context 'when user is logged in' do
      it 'redirects to profile page' do
        # Mock a logged in user
        get '/', {}, { 'rack.session' => { user: User.mock } }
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

  describe 'While not logged in, getting the' do
    context 'profile page' do
      it 'redirects to home page' do
        get '/profile'
        assert_redirect("home")
      end
    end

    context 'matching page' do
      it 'redirects to home page' do
        get '/matching'
        assert_redirect("home")
      end
    end

    context 'my mentees page' do
      it 'redirects to home page' do
        get '/matching/my_mentees'
        assert_redirect("home")
      end
    end

    context 'notification page' do
      it 'redirects to home page' do
        get '/notifications'
        assert_redirect("home")
      end
    end
  end

  describe 'After a ' do
    context 'profile page' do
      it 'redirects to home page' do
        get '/profile'
        assert_redirect("home")
      end
    end

    context 'matching page' do
      it 'redirects to home page' do
        get '/matching'
        assert_redirect("home")
      end
    end

    context 'my mentees page' do
      it 'redirects to home page' do
        get '/matching/my_mentees'
        assert_redirect("home")
      end
    end

    context 'notification page' do
      it 'redirects to home page' do
        get '/notifications'
        assert_redirect("home")
      end
    end
  end
end
