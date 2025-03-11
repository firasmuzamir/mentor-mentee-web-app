def check_login
    redirect "/" if session["user"].nil?
end