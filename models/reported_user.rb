require "time_difference"

class CredentialError < StandardError; end

require 'date'

# A report filed against a user, will be shown to admins, who can review it and decide whether to flag the user.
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
