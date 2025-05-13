require "rspec"

RSpec.describe MatchedUser do
  describe 'match creation' do
    context 'when valid mentee and mentor IDs are provided' do
      it 'creates a new match between the 2 users' do
        start_length = described_class.all.length
        described_class.create_match(3, 7)
        expect(described_class.all.length).to eq(start_length + 1)
      end
    end

    context 'when invalid mentee and mentor IDs are provided' do
      it 'raises an exception' do
        expect do
          described_class.create_match(7, 4)
        end.to raise_error(Sequel::ForeignKeyConstraintViolation)
      end
    end

    context 'when a duplicate match is created' do
      it 'raises an exception' do
        expect do
          described_class.create_match(1, 7)
        end.to raise_error(Sequel::UniqueConstraintViolation)
      end
    end
  end

  describe 'remove all matches' do
    context 'when valid mentee and mentor IDs are provided' do
      it 'clears the dataset, but notifies all users of the change' do
        matches_count = described_class.count
        # 2 Notifs per match, one for mentee, one for mentor
        assert_model_dataset_changed(Notification, 2 * matches_count) do
          described_class.remove_all_matches
        end
        expect(described_class.all).to be_empty
      end
    end
  end
end

RSpec.describe MatchingRequest do
  describe 'request creation' do
    context 'when valid mentee and mentor IDs are provided' do
      it 'creates a new match request between the 2 users' do
        start_length = described_class.all.length
        described_class.create_match_request(3, 7, 'Please Match with me :)')
        expect(described_class.all.length).to eq(start_length + 1)
      end
    end

    context 'when invalid mentee and mentor IDs are provided' do
      it 'raises an exception' do
        expect do
          described_class.create_match_request(7, 4, 'Please Match with me :)')
        end.to raise_error(Sequel::ForeignKeyConstraintViolation)
      end
    end

    context 'when a duplicate request is created' do
      it 'raises an exception' do
        expect do
          described_class.create_match_request(5, 8, 'Please Match with me :)')
        end.to raise_error(DuplicateError,
                           "A match request already exists for the mentee with id: 5, and mentor with id: 8")
      end
    end

    context 'when a request is created and a match already exists for these IDs' do
      it 'raises an exception' do
        expect do
          described_class.create_match_request(1, 7, 'Please Match with me :)')
        end.to raise_error(DuplicateError,
                           "A confirmed match already exists for the mentee with id: 1, and mentor with id: 7")
      end
    end
  end

  describe 'request confirmation' do
    context 'when the request exists' do
      it 'promotes the request to a confirmed match' do
        start_request_length = described_class.all.length
        start_match_length = MatchedUser.all.length

        described_class.confirm_request(5, 8)
        expect(described_class.all.length).to eq(start_request_length - 1)
        expect(MatchedUser.all.length).to eq(start_match_length + 1)
      end
    end

    context 'when the request does not exist' do
      it 'raises an exception' do
        expect do
          described_class.confirm_request(3, 7)
        end.to raise_error(NotFoundError, 'Request not found for mentee with id: 3, and mentor with id: 7')
      end
    end
  end
end
