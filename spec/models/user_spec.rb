require "rspec"

RSpec.describe User do
  describe 'age' do
    it "returns the correct age in years" do
      expect(User.mock.age).to eq(25)
    end
  end

  describe 'mentee?' do
    it "is a mentee" do
      expect(User.mock.is_mentee?).to be true
      expect(User.mock.is_mentor?).to be false
    end
  end

  describe 'authenticate' do
    context 'when correct credentials are provided' do
      it 'returns an authorised user' do
        expect(User.authenticate("mentee@test.com", "mentee1")).to eq(User.with_pk!(1))
      end
    end

    context 'when an incorrect password is provided' do
      it 'raises an exception' do
        expect do
          User.authenticate("mentee@test.com",
                            "Incorrect")
        end.to raise_error(CredentialError, 'Incorrect Password, Inauthenticated')
      end
    end

    context 'when an email is provided that is not found' do
      it 'raises an exception' do
        expect do
          User.authenticate("nonexistent@sheffield.ac.uk",
                            "Irrelevant")
        end.to raise_error(CredentialError, 'Incorrect Email, User not found')
      end
    end
  end

  describe 'email_exists?' do
    context 'when the email exists' do
      it 'returns true' do
        expect(User.email_exists?("mentee@test.com")).to be true
      end
    end

    context 'when the email does not exist' do
      it 'returns false' do
        expect(User.email_exists?("nonexistent@sheffield.ac.uk")).to be false
      end
    end
  end

  describe 'query helpers' do
    context 'mentees' do
      it 'returns the mentees' do
        expected = [User.with_pk!(1), User.with_pk!(2), User.with_pk!(3), User.with_pk!(4), User.with_pk!(5),
                    User.with_pk!(6)]
        expect(User.mentees).to eq(expected)
      end
    end

    context 'mentors' do
      it 'returns the mentors' do
        expected = [User.with_pk!(7), User.with_pk!(8)]
        expect(User.mentors).to eq(expected)
      end
    end

    context 'admins' do
      it 'returns the admins' do
        expected = [User.with_pk!(9)]
        expect(User.admins).to eq(expected)
      end
    end
  end

  describe 'join helpers' do
    context 'mentee' do
      it 'returns the adjoined Mentee-User' do
        mentee = Mentee.with_pk!(1)
        expected = User.with_pk!(1)
        expected[:goals] = "My Goals are to improve at networking"

        expect(User.from_mentee(mentee)).to eq(expected)
      end
    end

    context 'mentor' do
      it 'returns the adjoined Mentor-User' do
        mentor = Mentor.with_pk!(7)
        expected = User.with_pk!(7)
        expected[:expertise] = "Expert in Networks."
        expected[:exp_start_date] = "01-01-2025"

        expect(User.from_mentor(mentor)).to eq(expected)
      end
    end
  end
end
