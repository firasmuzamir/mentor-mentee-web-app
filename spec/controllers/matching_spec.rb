require "rspec"

RSpec.describe "Matching" do
  describe 'GET /matching' do
    context 'when signed in as a mentee who is not on the waiting list but needs moving to it' do
      it 'adds them to the waiting list and redirects them to matching' do
        user_to_move = User.with_pk!(6)
        user_to_move.mentee.unmatched_since = (Date.today - 14).strftime('%d-%m-%Y') # Two weeks ago
        user_to_move.mentee.save_changes
        expect(user_to_move.mentee.should_be_on_wl?).to be true
        get '/matching', {}, { 'rack.session' => { user: user_to_move } }
        assert_redirect("matching")
        expect(user_to_move.mentee.on_wl?).to be true
      end
    end

    context 'when authenticated as an admin (they cannot access)' do
      it 'redirects them to admin dashboard' do
        user = User.with_pk!(9)
        admin = Admin.with_pk!(9)
        get '/matching', {}, { 'rack.session' => { user: user, admin: admin } }
        assert_redirect("admin-dashboard")
      end
    end
  end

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
        post '/matching/next_mentee', { at_max: false }, { 'rack.session' => { user_index: 1, user: User.with_pk!(7) } }
        assert_redirect("matching/my_mentees?number=2&at_max=false")
      end
    end

    context 'when the session is not set' do
      it 'sets the parameter to 0 and redirects to my_mentees page' do
        post '/matching/next_mentee', { at_max: false }, { 'rack.session' => { user: User.with_pk!(7) } }
        assert_redirect("matching/my_mentees?number=0&at_max=false")
      end
    end
  end

  describe 'POST /matching/prev_mentee' do
    context 'when the session variable is set' do
      it 'decrements the parameter and redirects to my_mentees page' do
        post '/matching/prev_mentee', { at_max: false }, { 'rack.session' => { user_index: 1, user: User.with_pk!(7) } }
        assert_redirect("matching/my_mentees?number=0&at_max=false")
      end
    end

    context 'when the session is not set' do
      it 'sets the parameter to 0 and redirects to my_mentees page' do
        post '/matching/prev_mentee', { at_max: false }, { 'rack.session' => { user: User.with_pk!(7) } }
        assert_redirect("matching/my_mentees?number=0&at_max=false")
      end
    end
  end

  describe 'POST /matching/request' do
    context 'when a mentee makes a request' do
      it 'creates a new request' do
        assert_record_created(MatchingRequest) do
          post '/matching/request', { mentor_id: 8, application_message: 'please accept me' },
               { 'rack.session' => { user: User.with_pk!(6) } }
        end
      end
    end
  end

  describe 'POST /matching/accept' do
    context 'when a mentor accepts a request' do
      it 'creates a new match' do
        assert_record_created(MatchedUser) do
          post '/matching/accept', { mentee_id: 6 },
               { 'rack.session' => { user: User.with_pk!(7), viewing_waiting: false } }
        end
      end
    end

    context 'when a mentor takes on a waiting mentee' do
      it 'creates a new match' do
        assert_record_created(MatchedUser) do
          post '/matching/accept', { mentee_id: 3 },
               { 'rack.session' => { user: User.with_pk!(8), viewing_waiting: true } }
        end
      end
    end
  end

  describe 'POST /matching/reject' do
    context 'when a mentor rejects a request' do
      it 'deletes the request' do
        assert_record_deleted(MatchingRequest) do
          post '/matching/reject', { mentee_id: 5 },
               { 'rack.session' => { user: User.with_pk!(8), viewing_waiting: false } }
        end
      end
    end
  end

  describe 'POST /matching/report' do
    context 'when a user makes a report' do
      it 'creates a new report' do
        assert_record_created(ReportedUser) do
          post '/matching/report', { id: 8, report_reason: 'Told me I was bad at writing tests >:(' },
               { 'rack.session' => { user: User.with_pk!(6) } }
        end
      end
    end
  end

  describe 'POST /matching/withdraw' do
    context 'when a user makes a withdraw request' do
      it 'creates a new withdraw request' do
        assert_record_created(WithdrawRequest) do
          post '/matching/withdraw', { id: 7, withdraw_reason: 'Always rude to me' },
               { 'rack.session' => { user: User.with_pk!(2) } }
        end
      end
    end
  end
end
