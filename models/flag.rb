class Flag < Sequel::Model(:flags)
  one_to_one :reported_user, key: :report_id # One flag relates to one report
end
