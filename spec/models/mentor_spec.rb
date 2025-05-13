require "rspec"

RSpec.describe Mentor do
  describe 'getting a matched mentor' do
    context 'when a match exists' do
      it 'returns the mentees as an array' do
        mentor = described_class.with_pk!(7)
        expect(mentor.mentees).to eq([Mentee.with_pk!(1), Mentee.with_pk!(2)])
      end
    end

    context 'when a match does not exist' do
      it 'returns an empty array' do
        mentor = described_class.with_pk!(8)
        expect(mentor.mentees).to eq([])
      end
    end
  end

  describe 'getting a Mentee from User' do
    it 'returns a valid mentor object' do
      user = User.with_pk!(7)
      expect(described_class.from_user(user)).to eq(described_class.with_pk!(7))
    end
  end

  describe 'getting requests' do
    it 'returns match requests for this mentor as an array' do
      mentor = described_class.with_pk!(7)
      expect(mentor.requested).to eq([Mentee.with_pk!(6)])
    end
  end

  describe 'getting years of experience' do
    it 'returns the number of years of experience' do
      mentor = described_class.with_pk! (7)
      years = TimeDifference.between(Date.new(2020, 1, 1), Date.today).in_years.floor
      expect(mentor.years_of_exp).to eq(years)
    end
  end
end
