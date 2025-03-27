class Flag < Sequel::Model(:flags)
  many_to_one :user, key: :id # Many flags can relate to one user
end
