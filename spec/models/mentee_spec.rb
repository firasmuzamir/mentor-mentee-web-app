require "rspec"

RSpec.describe Mentee do
  describe 'getting a matched mentor' do
    context 'when a match exists' do
      it 'returns the mentor' do
        mentee = described_class.with_pk!(1)
        expect(mentee.mentor).to eq(Mentor.with_pk!(7))
      end
    end

    context 'when a match does not exist' do
      it 'returns null' do
        mentee = described_class.with_pk!(5)
        expect(mentee.mentor).to be_nil
      end
    end
  end

  describe 'getting a Mentee from User' do
    it 'returns a valid mentee object' do
      user = User.with_pk!(1)
      expect(described_class.from_user(user)).to eq(described_class.with_pk!(1))
    end
  end

  describe 'checking if mentee is on the waiting list' do
    context 'when the mentee is on the list' do
      it 'returns true' do
        mentees = [
          described_class.with_pk!(3),
          described_class.with_pk!(4),
          described_class.with_pk!(5)
        ]

        expect(mentees.all?(&:on_wl?)).to be true
      end
    end

    context 'when the mentee is not on the list' do
      it 'returns false' do
        mentees = [described_class.with_pk!(1), described_class.with_pk!(2)]
        expect(mentees.any?(&:on_wl?)).to be false
      end
    end

    context 'when querying with the waiting_list method' do
      it 'correct Mentee objects are returned' do
        expected = [
          described_class.with_pk!(3),
          described_class.with_pk!(4),
          described_class.with_pk!(5)
        ]

        expect(described_class.waiting_list).to eq(expected)
        expect(described_class.waiting_list.all?(&:on_wl?)).to be true
      end
    end
  end
end
