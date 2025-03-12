get "/matching" do
  @user_using = session["user"]

  if params.empty?

    users = @user_using.is_mentee? ? User.where(user_type: 'mentor').all : User.where(user_type: 'mentee').all

    num = users.count != 0 ? rand(0..users.count - 1) : nil

    if !num.nil? && users[num]
      id = users[num].id
      redirect "/matching?id=#{id}"
    else
      # error
      puts "user doesn't exist"
    end
  end

  @id = params.fetch("id")
  
  @user_displaying = User.first(id: @id)
  
  if @user_displaying.nil?
    @err = "No person with this id"
    # Send this error message somewhere?
  else
    @title = "Matching"
    erb :matching
  end
end

get "/matching-prev" do
  redirect "/matching" if params.empty?

  type = "mentor" if session["user"].is_mentee?
  type = "mentee" if session["user"].is_mentor?

  id_supplied = params.fetch("id")

  prev_user = User.where(Sequel[:id] < id_supplied, user_type: type).order(Sequel[:id].asc).first

  if prev_user.nil? # If the current user is the first user in the list of that type
    prev_user = User.where(user_type: type).order(Sequel[:id].desc).first # Gets the last user of this type
    
    # Check for errors here
  end

  redirect "/matching?id=#{prev_user.id}"
end

get "/matching-next" do
  redirect "/matching" if params.empty?

  type = "mentor" if session["user"].is_mentee?
  type = "mentee" if session["user"].is_mentor?

  id_supplied = params.fetch("id")

  next_user = User.where(Sequel[:id] > id_supplied, user_type: type).order(Sequel[:id].asc).first

  if next_user.nil? # If the current user is the last user in the list of that type
    next_user = User.where(user_type: type).order(Sequel[:id].asc).first # Gets the first user of this type
    
    # Check for errors here
  end

  redirect "/matching?id=#{next_user.id}"
end
