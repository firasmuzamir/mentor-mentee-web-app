require 'date'
require "time_difference"

# A Mentor references a User but also stores the area of expertise, years of experience and if they are an experienced mentor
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
    mentee_count = mentees.size

    mentee_count == max_mentees
  end

  def years_of_exp
    date = Date.strptime(exp_start_date, "%d-%m-%Y")
    TimeDifference.between(date, Date.today).in_years.floor
  end
end
