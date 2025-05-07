FROM ruby:3.2.2

WORKDIR /app

# Copying Gemfiles allows for better caching of gems
COPY Gemfile* ./

# Install dependencies
RUN bundle install

# Rest of application code is copied into image
COPY . .

EXPOSE 4567

# Run the command to start the Sinatra server
CMD ["bundle", "exec", "rackup", "--host", "0.0.0.0", "-p", "4567"]
