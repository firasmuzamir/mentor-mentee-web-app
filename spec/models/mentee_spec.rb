require "rspec"

RSpec.describe Mentee do
  describe 'getting a matched mentor' do
    context 'when a match exists' do
      it 'returns the mentor' do
        mentee = Mentee.with_pk!(1)
        expect(mentee.get_mentor).to eq(Mentor.with_pk!(7))
      end
    end

    context 'when a match does not exist' do
      it 'returns null' do
        mentee = Mentee.with_pk!(5)
        expect(mentee.get_mentor).to be_nil
      end
    end
  end

  describe 'getting a Mentee from User' do
    it 'returns a valid mentee object' do
      user = User.with_pk!(1)
      expect(Mentee.from_user(user)).to eq(Mentee.with_pk!(1))
    end
  end
end
