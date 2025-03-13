require "rspec"

RSpec.describe "Redirection" do
    describe 'GET Index' do
        context 'when user is logged in' do
            it 'redirects to profile page' do

            # Mock a logged in user
            get '/', {}, {'rack.session' => {:user => User.mock}}
            assert_redirect("profile")
            end
        end

        context 'when user is not logged in' do
            it 'redirects to login page' do
            
            get '/'
            assert_redirect("login")
            end
        end
    end
end