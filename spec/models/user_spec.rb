require "rspec"

RSpec.describe User do
  describe 'age' do
    it "returns the correct age in years" do
      expect(described_class.with_pk!(1).age).to eq(19)
    end

    it "returns nil if dob is nil" do
      user = described_class.with_pk!(1)
      user.dob = nil
      expect(user.age).to be_nil
    end
  end

  describe 'mentee?' do
    it "is a mentee" do
      expect(described_class.with_pk!(1).mentee?).to be true
      expect(described_class.with_pk!(1).mentor?).to be false
    end
  end

  describe 'authenticate' do
    context 'when correct credentials are provided' do
      it 'returns an authorised user' do
        expect(described_class.authenticate("mentee@test.com", "mentee1")).to eq(described_class.with_pk!(1))
      end
    end

    context 'when an incorrect password is provided' do
      it 'raises an exception' do
        expect do
          described_class.authenticate("mentee@test.com",
                                       "Incorrect")
        end.to raise_error(CredentialError, 'Incorrect Password, Inauthenticated')
      end
    end

    context 'when an email is provided that is not found' do
      it 'raises an exception' do
        expect do
          described_class.authenticate("nonexistent@sheffield.ac.uk",
                                       "Irrelevant")
        end.to raise_error(CredentialError, 'Incorrect Email, User not found')
      end
    end
  end

  describe 'email_exists?' do
    context 'when the email exists' do
      it 'returns true' do
        expect(described_class.email_exists?("mentee@test.com")).to be true
      end
    end

    context 'when the email does not exist' do
      it 'returns false' do
        expect(described_class.email_exists?("nonexistent@sheffield.ac.uk")).to be false
      end
    end
  end

  describe 'Calling query helpers' do
    context 'when mentees are required' do
      it 'returns the mentees' do
        expected = [
          described_class.with_pk!(1),
          described_class.with_pk!(2),
          described_class.with_pk!(3),
          described_class.with_pk!(4),
          described_class.with_pk!(5),
          described_class.with_pk!(6)
        ]

        expect(described_class.mentees).to eq(expected)
      end
    end

    context 'when mentors are required' do
      it 'returns the mentors' do
        expected = [described_class.with_pk!(7), described_class.with_pk!(8)]
        expect(described_class.mentors).to eq(expected)
      end
    end

    context 'when admins are required' do
      it 'returns the admins' do
        expected = [described_class.with_pk!(9)]
        expect(described_class.admins).to eq(expected)
      end
    end
  end

  describe 'Calling join helpers' do
    context 'when mentees are required' do
      it 'returns the adjoined Mentee-User' do
        mentee = Mentee.with_pk!(1)
        expected = described_class.with_pk!(1)
        expected[:goals] = "My Goals are to improve at networking"
        expected[:unmatched_since] = nil

        expect(described_class.from_mentee(mentee)).to eq(expected)
      end
    end

    context 'when mentors are required' do
      it 'returns the adjoined Mentor-User' do
        mentor = Mentor.with_pk!(7)
        expected = described_class.with_pk!(7)
        expected[:expertise] = "Expert in Networks."
        expected[:exp_start_date] = "01-01-2020"
        expected[:max_mentees] = 3
        expected[:experienced_mentor_since] = "01-04-2024"

        expect(described_class.from_mentor(mentor)).to eq(expected)
      end
    end
  end

  describe 'valid_password?' do
    context 'when the password is valid' do
      it 'returns true' do
        expect(described_class.valid_password?('Abcdef123@')).to be true
      end
    end

    context 'when the password does not have a lowercase letter' do
      it 'returns false' do
        expect(described_class.valid_password?('ABCDEF123@')).to be false
      end
    end

    context 'when the password does not have an uppercase letter' do
      it 'returns false' do
        expect(described_class.valid_password?('abcdef123@')).to be false
      end
    end

    context 'when the password does not contain a number' do
      it 'returns false' do
        expect(described_class.valid_password?('Abcdefgh@')).to be false
      end
    end

    context 'when the password is too short' do
      it 'returns false' do
        expect(described_class.valid_password?('Ab1@')).to be false
      end
    end

    context 'when there is no special character' do
      it 'returns false' do
        expect(described_class.valid_password?('Abcdef123')).to be false
      end
    end
  end
end
