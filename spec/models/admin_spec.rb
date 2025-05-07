require "rspec"

RSpec.describe Admin do
  describe 'authenticate' do
    it 'returns an authorised user if correct credentials are provided' do
      expect(described_class.authenticate("admin@test.com", "admin1")).to eq(described_class.with_pk!(9))
    end
  end

  describe 'email_exists?' do
    context 'when the email exists' do
      it 'returns true' do
        expect(described_class.email_exists?("admin@test.com")).to be true
      end
    end

    context 'when the email does not exist' do
      it 'returns false' do
        expect(described_class.email_exists?("nonexistent@sheffield.ac.uk")).to be false
      end
    end
  end
end
