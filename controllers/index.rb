get "/" do
  puts "Errors: #{flash[:error]}"
  puts "Success: #{flash[:success]}"
  redirect "/login" if session["user"].nil?
  redirect "/profile"
end
