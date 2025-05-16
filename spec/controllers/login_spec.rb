require "rspec"

RSpec.describe "POST /login" do
  context 'when user enters valid credentials' do
    it 'sets session and redirects to profile page' do
      post '/login', { email: "mentee@test.com", password: "mentee1" }
      expect(session[:user]).to eq(User.with_pk!(1))
      assert_redirect("profile")
    end
  end

  context 'when user enters admin details' do
    it 'does not set session' do
      post '/login', { email: "admin@test.com", password: "admin1" }
      expect(session[:user]).to be_nil
    end
  end

  context 'when user enters invalid email' do
    it 'does not set session' do
      post '/login', { email: "invalidemail@test.com", password: "irrelevant" }
      expect(session[:user]).to be_nil
    end
  end

  context 'when user enters invalid password for existing user' do
    it 'does not set session' do
      post '/login', { email: "mentee@test.com", password: "incorrect" }
      expect(session[:user]).to be_nil
    end
  end
end

RSpec.describe "POST /logout" do
  it 'clears the session and redirects' do
    post "/logout"
    expect(session).to be_empty
    assert_redirect("home")
  end
end
