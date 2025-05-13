require 'rspec'

RSpec.describe MatchingRequest do
  describe 'request creation' do
    context 'when valid mentee and mentor IDs are provided' do
      it 'creates a new match request between the 2 users' do
        expect(described_class.request_exists(3, 7)).to be false
        assert_record_created(described_class) do
          described_class.create_match_request(3, 7, "Please match with me :)")
        end
        expect(described_class.request_exists(3, 7)).to be true
      end

      it 'sends a notification to the mentor' do
        assert_record_created(Notification) do
          described_class.create_match_request(3, 7, "Please match with me :)")
        end
      end
    end

    context 'when invalid mentee and mentor IDs are provided' do
      it 'raises an exception' do
        expect do
          described_class.create_match_request(7, 4, "Please match with me :)")
        end.to raise_error(Sequel::ForeignKeyConstraintViolation)
        expect(described_class.request_exists(7, 4)).to be false
      end
    end

    context 'when a duplicate request is created' do
      it 'raises an exception' do
        expect do
          described_class.create_match_request(5, 8, "Please match with me :)")
        end.to raise_error(DuplicateError,
                           "A match request already exists for the mentee with id: 5, and mentor with id: 8")
        expect(described_class.request_exists(5, 8)).to be true
      end
    end

    context 'when a request is created and a match already exists for these IDs' do
      it 'raises an exception' do
        expect do
          described_class.create_match_request(1, 7, "Please match with me :)")
        end.to raise_error(DuplicateError,
                           "A confirmed match already exists for the mentee with id: 1, and mentor with id: 7")
      end
    end
  end

  describe 'request confirmation' do
    context 'when the request exists' do
      it 'promotes the request to a confirmed match' do
        assert_record_created(MatchedUser) do
          described_class.confirm_request(5, 8)
        end

        requests_for_user = described_class.where(mentee_id: 5)
        expect(requests_for_user).to be_empty
      end
    end

    context 'when the request does not exist' do
      it 'raises an exception' do
        expect do
          described_class.confirm_request(3, 8)
        end.to raise_error(NotFoundError, 'Request not found for mentee with id: 3, and mentor with id: 8')
      end
    end
  end

  describe "request existance" do
    context 'when the request exists' do
      it 'returns true' do
        expect(described_class.request_exists(5, 8)).to be true
      end
    end

    context 'when the request does not exist' do
      it 'returns false' do
        expect(described_class.request_exists(1, 8)).to be false
      end
    end
  end
end
