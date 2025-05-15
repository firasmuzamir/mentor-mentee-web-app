# Helpers relating to user authentication
module Auth
  def check_login
    redirect "/home" if session[:user].nil?
  end

  def check_admin_login
    redirect "/adminlogin" if session[:admin].nil?
  end

  def hash_password(password)
    OpenSSL::Digest.new('SHA256').hexdigest(password)
  end

  # Used by logging methods to display who the log pertains to
  def current_user_id
    defined?(session[:user]) ? current_user_id : nil
  end
end
