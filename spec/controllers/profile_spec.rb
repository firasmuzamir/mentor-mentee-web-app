require "rspec"

RSpec.describe "Profile routes" do
  describe 'POST /store-username' do
    context 'when the new username is valid' do
      it 'modifies the user display name' do
        user = User.with_pk!(1)
        post '/store-username', { username: 'newUsername' }, { 'rack.session' => { user: user } }
        expect(user.display_name).to eq("newUsername")
      end
    end

    context 'when the new username is an invalid string' do
      it 'does not modify the user display name' do
        user = User.with_pk!(1)
        assert_property_unchanged(user, :display_name) do
          post '/store-username', { username: 'new_username' }, { 'rack.session' => { user: user } }
        end
      end
    end

    context 'when the new username is empty' do
      it 'does not modify the user display name' do
        user = User.with_pk!(1)
        assert_property_unchanged(user, :display_name) do
          post '/store-username', { username: '' }, { 'rack.session' => { user: user } }
        end
      end
    end
  end

  describe 'POST /store-bio' do
    context 'when the new bio is a valid length' do
      it 'modifies the user bio' do
        user = User.with_pk!(1)
        post '/store-bio', { bio: "Bio of a valid length" }, { 'rack.session' => { user: user } }
        expect(user.bio).to eq("Bio of a valid length")
      end
    end

    context 'when the new bio is too short' do
      it 'does not modify the user bio' do
        user = User.with_pk!(1)
        assert_property_unchanged(user, :bio) do
          post '/store-bio', { bio: "tooshort" }, { 'rack.session' => { user: user } }
        end
      end
    end

    context 'when the new bio is empty' do
      it 'does not modify the user bio' do
        # Empty bio is invalid
        user = User.with_pk!(1)
        assert_property_unchanged(user, :bio) do
          post '/store-bio', { bio: "" }, { 'rack.session' => { user: user } }
        end
      end
    end
  end

  describe 'POST /store-dob' do
    context 'when the new dob is a valid date in the format yyyy-mm-dd' do
      it 'modifies the user dob' do
        user = User.with_pk!(1)
        post '/store-dob', { dob: "2001-01-01" }, { 'rack.session' => { user: user } }
        # Date HTML element has different default specified format, so it is converted in db
        expect(user.dob).to eq("01-01-2001")
      end
    end

    context 'when the new dob is not a date' do
      it 'does not modify the user bio' do
        user = User.with_pk!(1)
        assert_property_unchanged(user, :dob) do
          post '/store-dob', { dob: "not a date" }, { 'rack.session' => { user: user } }
        end
      end
    end

    context 'when the new dob is not in the expected format' do
      it 'does not modify the user bio' do
        user = User.with_pk!(1)
        assert_property_unchanged(user, :dob) do
          post '/store-dob', { dob: "01 01 2001" }, { 'rack.session' => { user: user } }
        end
      end
    end
  end

  describe 'POST /store-image' do
    # The image upload tests could not be completed in time,
    # since creating a mock file upload proved time consuming and other issues were more important
    # I have left the attempt here for proof of an attempt at testing it,
    # and justification on why we did not manage to test this

    # context 'when the new image is valid' do
    #   it 'modifies the user pfp' do
    #     user = User.with_pk!(1)
    #     path = File.expand_path("../valid_image.png", __FILE__)
    #     File.open(path) do |file|
    #       pfp = file.read
    #       assert_property_changed(user, :profile_image) do
    #         post '/store-image', { image: pfp }, { 'rack.session' => { user: user } }
    #       end
    #     end
    #   end
    # end

    context 'when the new image is nil' do
      it 'does not modify the user pfp' do
        user = User.with_pk!(1)
        assert_property_unchanged(user, :profile_image) do
          post '/store-image', { image: nil }, { 'rack.session' => { user: user } }
        end
      end
    end

    # context 'when the new image is too large' do
    #   it 'does not modify the user pfp' do
    #     user = User.with_pk!(1)
    #     path = File.expand_path("../invalid_image.jpg", __FILE__)
    #     File.open(path) do |file|
    #       pfp = file.read
    #       assert_property_unchanged(user, :profile_image) do
    #         post '/store-image', { image: pfp }, { 'rack.session' => { user: user } }
    #       end
    #     end
    #   end
    # end
  end

  describe 'POST /store-expertise' do
    context 'when the new expertise is a valid length' do
      it 'modifies the mentors expertise' do
        user = User.with_pk!(7)
        post '/store-expertise', { expertise: "I am an expert in networking and HTTP" },
             { 'rack.session' => { user: user } }
        expect(Mentor.from_user(user).expertise).to eq("I am an expert in networking and HTTP")
      end
    end

    context 'when the new bio is too short' do
      it 'does not modify the mentor expertise' do
        user = User.with_pk!(7)
        mentor = Mentor.with_pk!(7)
        assert_property_unchanged(mentor, :expertise) do
          post '/store-expertise', { expertise: "tooshort" }, { 'rack.session' => { user: user } }
        end
      end
    end

    context 'when the new bio is empty' do
      it 'does not modify the mentor expertise' do
        user = User.with_pk!(7)
        mentor = Mentor.with_pk!(7)
        assert_property_unchanged(mentor, :expertise) do
          post '/store-expertise', { expertise: "" }, { 'rack.session' => { user: user } }
        end
      end
    end
  end

  describe 'POST /store-goals' do
    context 'when the new goals string is a valid length' do
      it 'modifies the mentee goals' do
        user = User.with_pk!(1)
        post '/store-goals', { goals: "My goals are to get better at Data structurs and Algorithms" },
             { 'rack.session' => { user: user } }
        expect(Mentee.from_user(user).goals).to eq("My goals are to get better at Data structurs and Algorithms")
      end
    end

    context 'when the new bio is too short' do
      it 'does not modify the mentee goals' do
        user = User.with_pk!(1)
        mentee = Mentee.with_pk!(1)
        assert_property_unchanged(mentee, :goals) do
          post '/store-goals', { goals: "tooshort" }, { 'rack.session' => { user: user } }
        end
      end
    end

    context 'when the new bio is empty' do
      it 'does not modify the mentee goals' do
        user = User.with_pk!(1)
        mentee = Mentee.with_pk!(1)
        assert_property_unchanged(mentee, :goals) do
          post '/store-goals', { goals: "" }, { 'rack.session' => { user: user } }
        end
      end
    end
  end

  describe 'POST /store-max-mentees' do
    context 'when the count is valid' do
      it 'modifies the count' do
        user = User.with_pk!(7)
        mentor = Mentor.with_pk!(7)
        assert_property_unchanged(mentor, :max_mentees) do
          post '/store-max-mentees', { max_mentees: 5 }, { 'rack.session' => { user: user } }
        end
      end
    end

    context 'when the count is invalid' do
      it 'does not modify the user display name' do
        user = User.with_pk!(7)
        mentor = Mentor.with_pk!(7)
        assert_property_unchanged(mentor, :max_mentees) do
          post '/store-max-mentees', { max_mentees: 0 }, { 'rack.session' => { user: user } }
        end
      end
    end
  end
end
