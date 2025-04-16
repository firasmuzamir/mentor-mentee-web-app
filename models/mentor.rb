class Mentor < Sequel::Model(:mentors)
  one_to_one :user # Each one mentor is one user
  many_to_one :matching_request # There can be many matching requests for one mentor
  many_to_one :matched_user # Many mentees can be matched with one mentor

  def self.from_user(user)
    Mentor.where(id: user.id).first
  end

  def get_mentees
    matches = MatchedUser.where(mentor_id: id).select(:mentee_id)
    Mentee.where(id: matches).all
  end
end
