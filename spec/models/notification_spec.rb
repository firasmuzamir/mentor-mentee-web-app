require 'rspec'

RSpec.describe Notification do
  describe 'notification sending' do
    context 'when the user exists and the notification type is valid' do
      it 'creates a new notification' do
        assert_record_created(described_class) do
          described_class.send_notif(1, 13)
        end
      end
    end

    context 'when the user exists but the notification type does not' do
      it 'Errors' do
        expect do
          described_class.send_notif(1, 20)
        end.to raise_error(NotFoundError)
      end
    end

    context 'when the user does not exist' do
      it 'Errors' do
        expect do
          described_class.send_notif(20, 2)
        end.to raise_error(NotFoundError)
      end
    end
  end

  describe 'deleting a notication' do
    context 'when the notification exists' do
      it 'deletes the notification' do
        assert_record_deleted(described_class) do
          described_class.delete_notif(1)
        end
      end
    end

    context 'when the notification does not exist' do
      it 'raises an exception' do
        expect do
          described_class.delete_notif(20)
        end.to raise_error(NotFoundError)
      end
    end
  end
end
