require "time_difference"

class CredentialError < StandardError; end

class AdminEmailRequest < Sequel::Model(:admin_email_request)
  include Validation
  extend Validation

  def load(params)
    self.email = params.fetch("email", "").strip
  end

  def self.request_exist?(email)
    where(email: email).any?
  end

  def remove(email)
    where(email: email) == email
    email.remove
  end
end
