require "time_difference"

class CredentialError < StandardError; end

require 'date'

# Reports made to a user
class ReportedUser < Sequel::Model(:reported_users)
  many_to_one :user # Many reports can relate to one user

  def self.create_report(id, reason)
    report = ReportedUser.new
    report.id = id
    report.reason = reason
    report.date_issued = Date.today.strftime("%d-%m-%Y")
    report.save_changes
  end
end
