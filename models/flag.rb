# TODO! Document the purpose of this properly, how is it distinct from Report?
class Flag < Sequel::Model(:flags)
  many_to_one :user # Many flags can relate to one user

  def self.user_flags(user_id)
    Flag.where(id: user_id).all # Just returns an empty list if no flags
  end
end
