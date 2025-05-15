# A request filed by a user to withdraw from their match, will be shown to and can be confirmed by admins
class WithdrawRequest < Sequel::Model(:withdraw_requests)
  # Use to query users:
  many_to_one :requested_user, class: :User, key: :requested_id # Many withdraw requests can be made by one user
  many_to_one :withdraw_from_user, class: :User, key: :withdraw_from_id # Many withdraw requests can be for one user

  def self.create_withdraw_request(requested_user_id, withdraw_from_user_id, reason)
    request = WithdrawRequest.new
    request.requested_id = requested_user_id
    request.withdraw_from_id = withdraw_from_user_id
    request.reason = reason
    request.save_changes
  end

  def self.request_exists(requested_user_id, withdraw_from_user_id)
    !WithdrawRequest.where(requested_id: requested_user_id, withdraw_from_id: withdraw_from_user_id).empty?
  end
end
