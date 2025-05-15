require 'rspec'

RSpec.describe WithdrawRequest do
  describe 'creating a withdraw request' do
    context 'when calling the method with valid arguments' do
      it 'creates a new withdraw request' do
        assert_record_created(described_class) do
          described_class.create_withdraw_request(2, 7, "Bad at teaching, overly strict")
        end
      end
    end

    context 'when calling the method with invalid arguments' do
      it 'raises an exception' do
        expect do
          described_class.create_withdraw_request(1, 9_999_999, "text")
        end.to raise_error(Sequel::ForeignKeyConstraintViolation)
      end
    end

    context 'when creating a request that already exists' do
      it 'raises an exception' do
        expect(described_class.request_exists(1, 7)).to be true
        expect do
          described_class.create_withdraw_request(1, 7, "I am leaving the uni soon")
        end.to raise_error(Sequel::UniqueConstraintViolation)
      end
    end
  end

  describe 'checking a request exists' do
    context 'when calling the method with a request that exists' do
      it 'returns true' do
        expect(described_class.request_exists(1, 7)).to be true
      end
    end

    context 'when calling the method with a request that does not exists' do
      it 'returns false' do
        expect(described_class.request_exists(1, 5)).to be false
      end
    end
  end
end
