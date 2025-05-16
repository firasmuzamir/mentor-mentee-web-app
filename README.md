# UniConnect

An app which allows 1st year Computer Science students at the University of Steel City (mentees) to gain additional help and knowledge from older 3rd and 4th year students at the USC.
On the app, the mentees and mentors will login and create their own accounts and once created, they can match together, with each mentor taking responsibility over one or more mentees.

## Building and Running the app

There are a few different ways to run the app in order to test, develop and start a production server, which will be listed below.
First make sure you have Ruby version 3.2.2 installed, and bundler.
Once you have cloned the project, cd to the project root and run `bundle install`, in order to install dependencies.
Then, to run the app, you can choose from the following things to run.

### Server (codio only)

To start the server in codio, simply run `sinatra` in the project root in order to start the app server.
This is a command specific to codio and won't work on local machines. This will also not reload file system changes, but will write to the project database files.

### Docker production server (everywhere)

The docker container image is useful for a few reasons,
- It runs anywhere that has Docker
- It copies the files so changes to the database aren't reflected in the filesystem, so good for testing in dev without having to rollback
- It can be run easily in the background and attached to when needed

To run a production server with docker, which allows for more features, follow these steps:
1) Make sure docker is installed, if not, see [here](https://docs.docker.com/engine/install/)
2) Build the docker image using `docker build --tag sinatra-app .`. It is important to set this tag, as this is what is used in the `docker-compose` files
3) Run the server via docker compose using `docker compose up -d` to run in detached mode, or simply `docker compose up`
4) If running in attached mode, you will not be able to close the process without stopping the server.
5) If running in detached mode, and you want to see the console logs, you can run `docker attach sinatra-server`
6) In order to detach from this container, you can use Ctrl-p quickly followed by Ctrl-q
7) Since the files are built into the container image, making changes to the database will not be reflected in the filesystem

### Testing

Tests can be run using `bundle exec rspec` or simply `rspec`. These will also report coverage via the [SimpleCov](https://github.com/simplecov-ruby/simplecov) Gem.

### Development server

To run a development server with hot reloading, the rerun gem can be used. In codio, the sinatra command can be used: `rerun sinatra` otherwise `rerun ruby app.rb`, both in the project root will hot reload changes to the filesystem and restart the server.
> Note: This will reset the session, so you will need to sign in again once the server restarts.

## Using the app 

In order to create a new mentee or mentor account within the app, the password input must meet a number of criteria:
* More than 8 characters in total
* At least 1 uppercase letter
* At least 1 lowercase letter
* At least 1 number
* At least 1 special character from the following:
  * !@#$%^&*

If the criteria is not met, the account will not be successfully set up.
It is also necessary here to ensure passwords match and the terms and conditions are agreed to.

## Demonstration

https://www.youtube.com/watch?v=iKsO-o-m894