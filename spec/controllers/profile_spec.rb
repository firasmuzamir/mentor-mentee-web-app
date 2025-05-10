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

    context 'when the new username is an invalid string' do
      it 'does not modify the user display name' do
        user = User.with_pk!(1)
        old_name = user.display_name
        # Usernames with symbols are not allowed
        post '/store-username?username=new_username', {}, { 'rack.session' => { user: user } }
        expect(user.display_name).to eq(old_name)
      end
    end

    context 'when the new username is empty' do
      it 'does not modify the user display name' do
        user = User.with_pk!(1)
        old_name = user.display_name
        # Empty usernames are not allowed
        post '/store-username?username=', {}, { 'rack.session' => { user: user } }
        expect(user.display_name).to eq(old_name)
      end
    end
  end

  describe 'POST /store-bio' do
    context 'when the new bio is a valid length' do
      it 'modifies the user bio' do
        # Empty username is invalid
        user = User.with_pk!(1)
        post '/store-bio', { bio: "Bio of a valid length" }, { 'rack.session' => { user: user } }
        expect(user.bio).to eq("Bio of a valid length")
      end
    end

    context 'when the new bio is too short' do
      it 'does not modify the user bio' do
        user = User.with_pk!(1)
        old_bio = user.bio
        post '/store-bio', { bio: "tooshort" }, { 'rack.session' => { user: user } }
        expect(user.bio).to eq(old_bio)
      end
    end

    context 'when the new bio is empty' do
      it 'does not modify the user bio' do
        user = User.with_pk!(1)
        old_bio = user.bio
        post '/store-bio', { bio: "" }, { 'rack.session' => { user: user } }
        expect(user.bio).to eq(old_bio)
      end
    end
  end

  describe 'POST /store-max-mentees' do
    context 'when the count is valid' do
      it 'modifies the count' do
        user = User.with_pk!(7)
        post '/store-max-mentees?max_mentees=5', {}, { 'rack.session' => { user: user } }
        expect(Mentor.with_pk!(7).max_mentees).to eq(5)
      end
    end

    context 'when the count is invalid' do
      it 'does not modify the user display name' do
        user = User.with_pk!(7)
        old_count = Mentor.with_pk!(7).max_mentees
        post '/store-max-mentees?max_mentees=0', {}, { 'rack.session' => { user: user } }
        expect(Mentor.with_pk!(7).max_mentees).to eq(old_count)
      end
    end
  end
end
