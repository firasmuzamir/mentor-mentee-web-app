# Provide various functions for validating data
class NameError < StandardError; end
class ImageError < StandardError; end
class BioError < StandardError; end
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
end
