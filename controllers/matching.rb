get "/matching" do
  if params.empty?
    id = rand(1..10)

    redirect "/matching?id=#{id}"
  end
  
  @user = User.mock

  @title = "Matching"
  erb :matching

  # id = params.fetch("id")
  # if User.id_exists?(id)
  #   @err = "Couldn't find a user with this ID"
  #   erb :error
  # else
  #   @user = User[id]
  #   erb :matching
  # end
end

get "/matching-prev" do
  redirect "/matching" if params.empty?
end

get "/matching-next" do
  redirect "/matching" if params.empty?
end
