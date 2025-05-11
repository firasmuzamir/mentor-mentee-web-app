require "rspec"

RSpec.describe MatchedUser do
  describe 'match creation' do
    context 'when valid mentee and mentor IDs are provided' do
      it 'creates a new match between the 2 users' do
        expect(described_class.match_exists(3, 7)).to be false
        assert_record_created(described_class) do
          described_class.create_match(3, 7)
        end
        expect(described_class.match_exists(3, 7)).to be true
      end

      it 'sends a notification to the mentee and mentor' do
        assert_model_dataset_changed(Notification, 2) do
          described_class.create_match(3, 7)
        end
      end
    end

    context 'when invalid mentee and mentor IDs are provided' do
      it 'raises an exception' do
        expect do
          described_class.create_match(7, 4)
        end.to raise_error(Sequel::ForeignKeyConstraintViolation)
        expect(described_class.match_exists(7, 4)).to be false
      end
    end

    context 'when a duplicate match is created' do
      it 'raises an exception' do
        expect do
          described_class.create_match(1, 7)
        end.to raise_error(Sequel::UniqueConstraintViolation)
        expect(described_class.match_exists(1, 7)).to be true
      end
    end
  end
end
