require "rspec"
require 'date'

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

  describe 'checking if the mentee needs moving to the waiting list' do
    context 'when a mentee has been unmatched for less than a week' do
      it 'returns false' do
        user = User.new

        mentee = described_class.new
        mentee.id = user.id
        mentee.goals = "testing"
        mentee.unmatched_since = Date.today.strftime('%d-%m-%Y')

        expect(mentee.should_be_on_wl?).to be false
      end
    end

    context 'when a mentee has been unmatched for over a week' do
      it 'returns true' do
        user = User.new

        mentee = described_class.new
        mentee.id = user.id
        mentee.goals = "testing"
        mentee.unmatched_since = (Date.today - 14).strftime('%d-%m-%Y') # Two weeks ago

        expect(mentee.should_be_on_wl?).to be true
      end
    end

    context 'when a mentee is already matched or on the waiting list' do
      it 'returns false' do
        matched_mentee = described_class.with_pk!(1)
        wl_mentee = described_class.with_pk!(3)

        expect(matched_mentee.should_be_on_wl?).to be false
        expect(wl_mentee.should_be_on_wl?).to be false
      end
    end
  end
end
