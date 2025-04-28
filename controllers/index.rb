get "/" do
  redirect "/home" if session["user"].nil?
  redirect "/profile"
end
