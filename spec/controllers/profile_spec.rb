require "rspec"

RSpec.describe "Profile routes" do
  describe 'POST /store-username' do
    context 'when the new username is valid' do
      it 'modifies the user display name' do
        user = User.with_pk!(1)
        post '/store-username?username=newUsername', {}, { 'rack.session' => { user: user } }
        expect(user.display_name).to eq("newUsername")
      end
    end

    context 'when the new username is not valid' do
      it 'does not modify the user display name' do
        user = User.with_pk!(1)
        old_name = user.display_name
        # Usernames with symbols are not allowed
        post '/store-username?username=new_username', {}, { 'rack.session' => { user: user } }
        expect(user.display_name).to eq(old_name)
      end
    end
  end

  describe 'POST /store-bio' do
    context 'when the new bio is valid' do
      it 'modifies the user bio' do
        # Empty username is invalid
        user = User.with_pk!(1)
        post '/store-bio', { bio: "Bio of a valid length" }, { 'rack.session' => { user: user } }
        expect(user.bio).to eq("Bio of a valid length")
      end
    end

    context 'when the new bio is not valid' do
      it 'does not modify the user bio' do
        user = User.with_pk!(1)
        old_bio = user.bio
        post '/store-bio', { bio: "tooshort" }, { 'rack.session' => { user: user } }
        expect(user.bio).to eq(old_bio)
      end
    end
  end
end
