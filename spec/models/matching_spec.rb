require "rspec"

RSpec.describe MatchedUser do
  describe 'match creation' do
    context 'when valid mentee and mentor IDs are provided' do
      it 'creates a new match between the 2 users' do
        start_length = MatchedUser.all.length
        MatchedUser.create_match(3, 7)
        expect(MatchedUser.all.length).to eq(start_length + 1)
      end
    end

    context 'when invalid mentee and mentor IDs are provided' do
      it 'raises an exception' do
        expect do
          MatchedUser.create_match(7, 4)
        end.to raise_error(Sequel::ForeignKeyConstraintViolation)
      end
    end

    context 'when a duplicate match is created' do
      it 'raises an exception' do
        expect do
          MatchedUser.create_match(1, 7)
        end.to raise_error(Sequel::UniqueConstraintViolation)
      end
    end
  end
end
