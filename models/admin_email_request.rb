# A request from somebody to register as a new admin, storing the email they wish to use
class AdminEmailRequest < Sequel::Model(:admin_email_request)
  include Validation
  extend Validation

  def self.request_exist?(email)
    where(email: email).any?
  end
end
