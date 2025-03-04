get "/" do
    redirect "/login" if session["user"].nil?
    redirect "/profile"
end