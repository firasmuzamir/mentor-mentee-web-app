# A Mentor references a User but also stores the area of expertise and years of experience
class Mentor < Sequel::Model(:mentors)
  one_to_one :user, key: :id # Each one mentor is one user
  one_to_many :matching_requests, key: :id # One mentor can have many matching requests
  one_to_many :matched_users, key: :id # One mentor can match with many mentees

  def self.from_user(user)
    Mentor.where(id: user.id).first
  end

  def mentees
    Mentee.where(id: MatchedUser.where(mentor_id: id).select(:mentee_id)).all
  end

  def requested
    Mentee.where(id: MatchingRequest.where(mentor_id: id).select(:mentee_id)).all
  end

  def max_mentees_reached?
    mentee_count = get_mentees.size

    mentee_count == max_mentees
  end
end
