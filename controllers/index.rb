get "/" do
    redirect "/login" if session["user_login"].nil?
    redirect "/profile"
end