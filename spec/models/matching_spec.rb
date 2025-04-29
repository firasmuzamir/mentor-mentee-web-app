require "rspec"

RSpec.describe MatchedUser do
  describe 'match creation' do
    context 'when valid mentee and mentor IDs are provided' do
      it 'creates a new match between the 2 users' do
        start_length = MatchedUser.all.length
        expect(MatchedUser.match_exists(3, 7)).to be false
        MatchedUser.create_match(3, 7)
        expect(MatchedUser.all.length).to eq(start_length + 1)
        expect(MatchedUser.match_exists(3, 7)).to be true
      end
    end

    context 'when invalid mentee and mentor IDs are provided' do
      it 'raises an exception' do
        expect do
          MatchedUser.create_match(7, 4)
        end.to raise_error(Sequel::ForeignKeyConstraintViolation)
        expect(MatchedUser.match_exists(7, 4)).to be false
      end
    end

    context 'when a duplicate match is created' do
      it 'raises an exception' do
        expect do
          MatchedUser.create_match(1, 7)
        end.to raise_error(Sequel::UniqueConstraintViolation)
        expect(MatchedUser.match_exists(1, 7)).to be true
      end
    end
  end
end

RSpec.describe MatchingRequest do
  describe 'request creation' do
    context 'when valid mentee and mentor IDs are provided' do
      it 'creates a new match request between the 2 users' do
        start_length = MatchingRequest.all.length
        expect(MatchingRequest.request_exists(3, 7)).to be false
        MatchingRequest.create_match_request(3, 7)
        expect(MatchingRequest.all.length).to eq(start_length + 1)
        expect(MatchingRequest.request_exists(3, 7)).to be true
      end
    end

    context 'when invalid mentee and mentor IDs are provided' do
      it 'raises an exception' do
        expect do
          MatchingRequest.create_match_request(7, 4)
        end.to raise_error(Sequel::ForeignKeyConstraintViolation)
        expect(MatchingRequest.request_exists(7, 4)).to be false
      end
    end

    context 'when a duplicate request is created' do
      it 'raises an exception' do
        expect do
          MatchingRequest.create_match_request(5, 8)
        end.to raise_error(Sequel::UniqueConstraintViolation)
        expect(MatchingRequest.request_exists(5, 8)).to be true
      end
    end

    context 'when a request is created and a match already exists for these IDs' do
      it 'raises an exception' do
        expect do
          MatchingRequest.create_match_request(1, 7)
        end.to raise_error(DuplicateError,
                           "A confirmed match already exists for the mentee with id: 1, and mentor with id: 7")
      end
    end
  end

  describe 'request confirmation' do
    context 'when the request exists' do
      it 'promotes the request to a confirmed match' do
        start_request_length = MatchingRequest.all.length
        start_match_length = MatchedUser.all.length

        MatchingRequest.confirm_request(5)
        expect(MatchingRequest.all.length).to eq(start_request_length - 1)
        expect(MatchedUser.all.length).to eq(start_match_length + 1)
      end
    end

    context 'when the request does not exist' do
      it 'raises an exception' do
        expect do
          MatchingRequest.confirm_request(3)
        end.to raise_error(NotFoundError, 'Request not found for mentee_id 3')
      end
    end
  end
end
