require 'rspec'

RSpec.describe Flag do
  describe 'get list of flags for a specific user' do
    context 'when a user with flag(s) is provided' do
      it 'returns the number of user flags' do
        first_user_flags = described_class.user_flags(7)
        expect(first_user_flags.size).to eq(1)
      end

      it 'returns the first user flag reason' do
        first_user_flags = described_class.user_flags(7)
        expect(first_user_flags[0].reason).to eq("Rude to mentee")
      end

      it 'returns the flag date issued' do
        first_user_flags = described_class.user_flags(7)
        expect(first_user_flags[0].date_issued).to eq("06-04-2025")
      end

      it 'returns the number of user flags' do
        second_user_flags = described_class.user_flags(6)
        expect(second_user_flags.size).to eq(2)
      end

      it 'returns the second user flag reason' do
        second_user_flags = described_class.user_flags(6)
        expect(second_user_flags[0].reason).to eq("Said a naughty word in their bio")
      end

      it 'returns the second user flag date issued' do
        second_user_flags = described_class.user_flags(6)
        expect(second_user_flags[0].date_issued).to eq("12-04-2025")
      end
    end

    context "when a user with no flags is provided" do
      it 'returns an empty list' do
        list = described_class.user_flags(1)
        expect(list.empty?).to be true
      end
    end
  end
end
