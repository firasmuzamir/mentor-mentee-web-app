class WaitingUser < Sequel::Model(:waiting_users)
  one_to_one :mentee, key: :id # One waiting user is one mentee

  def self.get_mentees
    Mentee.where(id: WaitingUser.select(:id)).all
  end
end
