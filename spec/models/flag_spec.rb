require 'rspec'

RSpec.describe Flag do
  describe 'get list of flags for a specific user' do
    context 'when a user with flag(s) is provided' do
      it 'returns the flag(s)' do
        first_user_flags = described_class.user_flags(7)
        expect(first_user_flags.size).to eq(1)
        expect(first_user_flags[0].reason).to eq("Rude to mentee")
        expect(first_user_flags[0].date_issued).to eq("06-04-2025")

        second_user_flags = described_class.user_flags(6)
        expect(second_user_flags.size).to eq(2)
        expect(second_user_flags[0].reason).to eq("Said a naughty word in their bio")
        expect(second_user_flags[0].date_issued).to eq("12-04-2025")
        expect(second_user_flags[1].reason).to eq("Was rude to an admin")
        expect(second_user_flags[1].date_issued).to eq("07-05-2025")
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
