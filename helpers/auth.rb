# Helpers relating to user authentication
module Auth
  def check_login
    redirect "/home" if session["user"].nil?
  end

  def hash_password(password)
    OpenSSL::Digest.new('SHA256').hexdigest(password)
  end
end
