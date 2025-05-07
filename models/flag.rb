# TODO! Document the purpose of this properly, how is it distinct from Report?
class Flag < Sequel::Model(:flags)
  many_to_one :user # Many flags can relate to one user
end
