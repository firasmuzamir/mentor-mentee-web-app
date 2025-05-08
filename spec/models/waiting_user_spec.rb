require 'rspec'

RSpec.describe WaitingUser do
  describe 'getting a list of the mentees on the waiting list' do
    context 'when calling the method' do
      it 'returns a list of all the mentees on the list' do
        list = described_class.mentees
        expect(list.size).to eq(3)
        expect(list[0].id).to eq(3)
        expect(list[0].goals).to eq('My Goals are to stop crying after the miro assignment')
        expect(list[1].id).to eq(4)
        expect(list[1].goals).to eq('My Goals are to finish the java assignment')
        expect(list[2].id).to eq(5)
        expect(list[2].goals).to eq('My Goals are to finish this assignment with a good mark')
      end
    end
  end

  describe 'taking on a mentee' do
    context 'when a valid mentor takes on a valid mentee' do
      it 'promotes the waiting user to a confirmed match' do
        assert_record_deleted(described_class) do
          described_class.take_on(3, 8)
        end

        assert_record_created(MatchedUser) do
          described_class.take_on(4, 8)
        end
      end
    end

    context 'when a valid mentor takes on an invalid mentee' do
      it 'raises an exception' do
        expect do
          described_class.take_on(1, 8)
        end.to raise_error(NotFoundError, "Waiting User not found for mentee_id 1")
      end
    end

    context 'when an invalid mentor takes on a valid mentee' do
      it 'raises an exception' do
        expect do
          described_class.take_on(3, 2) # Both mentees
        end.to raise_error(Sequel::ForeignKeyConstraintViolation)
      end
    end
  end
end
