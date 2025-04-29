require "rspec"

RSpec.describe Mentor do
  describe 'getting a matched mentor' do
    context 'when a match exists' do
      it 'returns the mentees as an array' do
        mentor = Mentor.with_pk!(7)
        expect(mentor.get_mentees).to eq([Mentee.with_pk!(1), Mentee.with_pk!(2)])
      end
    end

    context 'when a match does not exist' do
      it 'returns an empty array' do
        mentor = Mentor.with_pk!(8)
        expect(mentor.get_mentees).to eq([])
      end
    end
  end

  describe 'getting a Mentee from User' do
    it 'returns a valid mentor object' do
      user = User.with_pk!(7)
      expect(Mentor.from_user(user)).to eq(Mentor.with_pk!(7))
    end
  end

  describe 'getting requests' do
    it 'returns match requests for this mentor as an array' do
      mentor = Mentor.with_pk!(7)
      expect(mentor.get_requested).to eq([Mentee.with_pk!(6)])
    end
  end
end
