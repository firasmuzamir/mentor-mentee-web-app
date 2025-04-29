require "rspec"

RSpec.describe "Matching" do
  describe 'POST /matching/next' do
    context 'when the session variable is set' do
      it 'increments the parameter and redirects to match page' do
        post '/matching/next', {}, { 'rack.session' => { user_index: 1, user: User.with_pk!(7) } }
        assert_redirect("matching?number=2")
      end
    end

    context 'when the session is not set' do
      it 'sets the parameter to 0 and redirects to match page' do
        post '/matching/next', {}, { 'rack.session' => { user: User.with_pk!(7) } }
        assert_redirect("matching?number=0")
      end
    end
  end

  describe 'POST /matching/prev' do
    context 'when the session variable is set' do
      it 'decrements the parameter and redirects to match page' do
        post '/matching/prev', {}, { 'rack.session' => { user_index: 1, user: User.with_pk!(7) } }
        assert_redirect("matching?number=0")
      end
    end

    context 'when the session is not set' do
      it 'sets the parameter to 0 and redirects to match page' do
        post '/matching/prev', {}, { 'rack.session' => { user: User.with_pk!(7) } }
        assert_redirect("matching?number=0")
      end
    end
  end

  describe 'POST /matching/next_mentee' do
    context 'when the session variable is set' do
      it 'increments the parameter and redirects to my_mentees page' do
        post '/matching/next_mentee', {}, { 'rack.session' => { user_index: 1, user: User.with_pk!(7) } }
        assert_redirect("matching/my_mentees?number=2")
      end
    end

    context 'when the session is not set' do
      it 'sets the parameter to 0 and redirects to my_mentees page' do
        post '/matching/next_mentee', {}, { 'rack.session' => { user: User.with_pk!(7) } }
        assert_redirect("matching/my_mentees?number=0")
      end
    end
  end

  describe 'POST /matching/prev_mentee' do
    context 'when the session variable is set' do
      it 'decrements the parameter and redirects to my_mentees page' do
        post '/matching/prev_mentee', {}, { 'rack.session' => { user_index: 1, user: User.with_pk!(7) } }
        assert_redirect("matching/my_mentees?number=0")
      end
    end

    context 'when the session is not set' do
      it 'sets the parameter to 0 and redirects to my_mentees page' do
        post '/matching/prev_mentee', {}, { 'rack.session' => { user: User.with_pk!(7) } }
        assert_redirect("matching/my_mentees?number=0")
      end
    end
  end
end
