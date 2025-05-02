# Provide various functions for validating data
class NameError < StandardError; end
class ImageError < StandardError; end
class BioError < StandardError; end
class MaxMenteeError < StandardError; end
class NotFoundError < StandardError; end
class DuplicateError < StandardError; end

# Helpers relating to data validation and sanitisation
module Validation
  def str_email_address?(str)
    return false if str.nil?

    str.match?(/\A\S+@\S+\Z/)
  end

  def str_digits?(str)
    return false if str.nil?

    str.match?(/^(\d)+$/)
  end

  def str_length?(str, len)
    return false if str.nil?

    str.length == len
  end

  def str_min_length?(str, min_len)
    return false if str.nil?

    str.length >= min_len
  end

  def str_max_length?(str, max_len)
    return false if str.nil?

    str.length <= max_len
  end

  def str_uk_telephone?(str)
    return false if str.nil?

    str = str.delete(" ").delete("-")
    str.start_with?(str, "0") && str_min_length?(str, 10) && str_max_length?(str, 11)
  end

  def str_yyyy_mm_dd_date?(str)
    return false if str.nil?

    y, m, d = str.split("-")

    return Date.valid_date?(y.to_i, m.to_i, d.to_i) if str_length?(y, 4)

    false
  end

  def valid_name?(display_name)
    if display_name.empty?
      raise NameError, "cannot be empty."
    elsif !display_name.match?(/\A[a-zA-Z\s]+\z/)
      raise NameError, "cannot enter numbers or symbols."
    end
  end

  def valid_image?(profile_image)
    if profile_image.nil? || profile_image[:tempfile].nil?
      raise ImageError, "no image uploaded."
    elsif profile_image.size > 5.megabytes
      raise ImageError, "file size too large."
    end
  end

  def valid_bio?(bio)
    if bio.empty?
      raise BioError, "cannot be empty."
    elsif bio.length < 10
      raise BioError, "must be at least 10 characters long."
    end
  end

  def valid_max_mentees?(mentor, max_mentees)
    setting = AppSetting.where(key: 'max_mentees').first
    if setting.nil?
      raise MaxMenteeError, "no max amount of mentees has been set by the admins / exists in the database"
    end

    max_can_have = setting.value.to_i
    mentees_count = mentor.get_mentees.size

    if !str_digits?(max_mentees)
      raise MaxMenteeError, "not a valid number"
    end

    max_mentees = max_mentees.to_i

    if max_mentees <= 0
      raise MaxMenteeError, "not a valid number of mentees"
    elsif max_mentees < mentees_count
      raise MaxMenteeError, "already have more mentees than this number"
    elsif max_mentees > max_can_have
      raise MaxMenteeError, "this exceeds the max amount of mentees you are allowed"
    end
  end
end
