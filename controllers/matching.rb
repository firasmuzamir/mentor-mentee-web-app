get "/matching" do
  if params.empty?
    n = 10
    id = rand(1..10)

    redirect "/matching?id=#{id}"
  end
  
  id = params.fetch("id")

  # fetch values using ID, but supply values for now:
  @name = "Joe Bloggs"
  @email = "JoeBloggs@sheffield.ac.uk"
  @age = 22 # work out from 
  @raw_binary_data = 1010 #profile image
  @bio = "Hello my name is Joe Bloggs and I like to mentor people"


  erb :matching
end

get "/matching-prev" do
  if params.empty?
    redirect "/matching"
  end
end

get "/matching-next" do
  if params.empty?
    redirect "/matching"
  end
end