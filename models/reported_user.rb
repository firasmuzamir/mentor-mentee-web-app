class ReportedUser < Sequel::Model(:reported_users)
  many_to_one :user, key: :id # Many reports can relate to one user
end
