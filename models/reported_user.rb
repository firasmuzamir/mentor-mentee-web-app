class ReportedUser < Sequel::Model(:reported_users)
  many_to_one :user, key: :user_id # Many reports can relate to one user
  one_to_one :flag, key: :report_id # One report can be one flag
end
