# In this assignment, you'll be using the domain model from hw1 (found in the hw1-solution.sql file)
# to create the database structure for "KMDB" (the Kellogg Movie Database).
# The end product will be a report that prints the movies and the top-billed
# cast for each movie in the database.

# To run this file, run the following command at your terminal prompt:
# `rails runner kmdb.rb`

# Requirements/assumptions
#
# - There will only be three movies in the database – the three films
#   that make up Christopher Nolan's Batman trilogy.
# - Movie data includes the movie title, year released, MPAA rating,
#   and studio.
# - There are many studios, and each studio produces many movies, but
#   a movie belongs to a single studio.
# - An actor can be in multiple movies.
# - Everything you need to do in this assignment is marked with TODO!
# - Note rubric explanation for appropriate use of external resources.

# Rubric
#
# There are three deliverables for this assignment, all delivered within
# this repository and submitted via GitHub and Canvas:
# 
#
# - Generate the models and migration files to match the domain model from hw1.
#   Table and columns should match the domain model. Execute the migration
#   files to create the tables in the database. (5 points)
#   
# - Insert the "Batman" sample data using ruby code. Do not use hard-coded ids.
#   Delete any existing data beforehand so that each run of this script does not
#   create duplicate data. (5 points)
#   
# - Query the data and loop through the results to display output similar to the
#   sample "report" below. (10 points)
#   
# - You are welcome to use external resources for help with the assignment (including
#   colleagues, AI, internet search, etc). However, the solution you submit must
#   utilize the skills and strategies covered in class. Alternate solutions which
#   do not demonstrate an understanding of the approaches used in class will receive
#   significant deductions. Any concern should be raised with faculty prior to the due date.

# Submission
#
# - "Use this template" to create a brand-new "hw2" repository in your
#   personal GitHub account, e.g. https://github.com/<USERNAME>/hw2
# - Do the assignment, committing and syncing often
# - When done, commit and sync a final time before submitting the GitHub
#   URL for the finished "hw2" repository as the "Website URL" for the
#   Homework 2 assignment in Canvas

# Successful sample output is as shown:

# Movies
# ======
# Batman Begins          2005           PG-13  Warner Bros.
# The Dark Knight        2008           PG-13  Warner Bros.
# The Dark Knight Rises  2012           PG-13  Warner Bros.

# Top Cast
# ========
# Batman Begins          Christian Bale        Bruce Wayne
# Batman Begins          Michael Caine         Alfred
# Batman Begins          Liam Neeson           Ra's Al Ghul
# Batman Begins          Katie Holmes          Rachel Dawes
# Batman Begins          Gary Oldman           Commissioner Gordon
# The Dark Knight        Christian Bale        Bruce Wayne
# The Dark Knight        Heath Ledger          Joker
# The Dark Knight        Aaron Eckhart         Harvey Dent
# The Dark Knight        Michael Caine         Alfred
# The Dark Knight        Maggie Gyllenhaal     Rachel Dawes
# The Dark Knight Rises  Christian Bale        Bruce Wayne
# The Dark Knight Rises  Gary Oldman           Commissioner Gordon
# The Dark Knight Rises  Tom Hardy             Bane
# The Dark Knight Rises  Joseph Gordon-Levitt  John Blake
# The Dark Knight Rises  Anne Hathaway         Selina Kyle

# Represented by agent
# ====================
# Christian Bale

# Delete existing data, so you'll start fresh each time this script is run.
# Use `Model.destroy_all` code.
Studio.destroy_all
Movie.destroy_all
Actor.destroy_all
Role.destroy_all
Agent.destroy_all


# Generate models and tables, according to the domain model.
# Note - Models have been generated via command line via rails generate model ____
# They were then migrated via rails db:migrate

# Insert data into the database that reflects the sample data shown above.
# Do not use hard-coded foreign key IDs.

# // Studio
warner = Studio.new
warner["name"] = "Warner Bros."
warner.save


# // Movies
begins = Movie.new
begins["title"] = "Batman Begins"
begins["year_released"] = 2005
begins["rated"] = "PG-13"
begins["studio_id"] = warner["id"]
begins.save

dark_knight = Movie.new
dark_knight["title"] = "The Dark Knight"
dark_knight["year_released"] = 2008
dark_knight["rated"] = "PG-13"
dark_knight["studio_id"] = warner["id"]
dark_knight.save

dark_knight_rises = Movie.new
dark_knight_rises["title"] = "The Dark Knight Rises"
dark_knight_rises["year_released"] = 2012
dark_knight_rises["rated"] = "PG-13"
dark_knight_rises["studio_id"] = warner["id"]
dark_knight_rises.save

# // Actors
christian_bale = Actor.new
christian_bale["name"] = "Christian Bale"
christian_bale.save

michael_caine = Actor.new
michael_caine["name"] = "Michael Caine"
michael_caine.save

liam_neeson = Actor.new
liam_neeson["name"] = "Liam Neeson"
liam_neeson.save

katie_holmes = Actor.new
katie_holmes["name"] = "Katie Holmes"
katie_holmes.save

gary_oldman = Actor.new
gary_oldman["name"] = "Gary Oldman"
gary_oldman.save

heath_ledger = Actor.new
heath_ledger["name"] = "Heath Ledger"
heath_ledger.save

aaron_eckhart = Actor.new
aaron_eckhart["name"] = "Aaron Eckhart"
aaron_eckhart.save

maggie_gyllenhaal = Actor.new
maggie_gyllenhaal["name"] = "Maggie Gyllenhaal"
maggie_gyllenhaal.save

tom_hardy = Actor.new
tom_hardy["name"] = "Tom Hardy"
tom_hardy.save

j_gordon_levitt = Actor.new
j_gordon_levitt["name"] = "Joseph Gordon-Levitt"
j_gordon_levitt.save

anne_hathaway = Actor.new
anne_hathaway["name"] = "Anne Hathaway"
anne_hathaway.save

# // Batman Begins Roles
Role.create(movie_id: begins.id, actor_id: christian_bale.id, character_name: "Bruce Wayne")
Role.create(movie_id: begins.id, actor_id: michael_caine.id, character_name: "Alfred")
Role.create(movie_id: begins.id, actor_id: liam_neeson.id, character_name: "Ra's Al Ghul")
Role.create(movie_id: begins.id, actor_id: katie_holmes.id, character_name: "Rachel Dawes")
Role.create(movie_id: begins.id, actor_id: gary_oldman.id, character_name: "Commissioner Gordon")

# // Dark Knight Roles
Role.create(movie_id: dark_knight.id, actor_id: christian_bale.id, character_name: "Bruce Wayne")
Role.create(movie_id: dark_knight.id, actor_id: heath_ledger.id, character_name: "Joker")
Role.create(movie_id: dark_knight.id, actor_id: aaron_eckhart.id, character_name: "Harvey Dent")
Role.create(movie_id: dark_knight.id, actor_id: michael_caine.id, character_name: "Alfred")
Role.create(movie_id: dark_knight.id, actor_id: maggie_gyllenhaal.id, character_name: "Rachel Dawes")

# // Dark Knight Rises Roles
Role.create(movie_id: dark_knight_rises.id, actor_id: christian_bale.id, character_name: "Bruce Wayne")
Role.create(movie_id: dark_knight_rises.id, actor_id: gary_oldman.id, character_name: "Commissioner Gordon")
Role.create(movie_id: dark_knight_rises.id, actor_id: tom_hardy.id, character_name: "Bane")
Role.create(movie_id: dark_knight_rises.id, actor_id: j_gordon_levitt.id, character_name: "John Blake")
Role.create(movie_id: dark_knight_rises.id, actor_id: anne_hathaway.id, character_name: "Selina Kyle")


# // Agent
ari = Agent.new
ari["name"] = "Ari Emanuel"
ari.save

christian_bale["agent_id"] = ari.id
christian_bale.save


# Prints a header for the movies output
puts "Movies"
puts "======"
puts ""

all_movies = Movie.all
for movie in all_movies
  studio = Studio.find_by({ "id" => movie["studio_id"] })
  puts "#{movie["title"].ljust(22)} #{movie["year_released"]} #{movie["rated"].ljust(6)} #{studio["name"]}"
end

# Prints a header for the cast output
puts ""
puts "Top Cast"
puts "========"
puts ""

all_roles = Role.all
for role in all_roles
  movie = Movie.find_by({ "id" => role["movie_id"] })
  actor = Actor.find_by({ "id" => role["actor_id"] })
  puts "#{movie["title"].ljust(22)} #{actor["name"].ljust(20)} #{role["character_name"]}"
end

# Prints a header for the agent's list of represented actors output
puts ""
puts "Represented by agent"
puts "===================="
puts ""

agent = Agent.find_by({ "name" => "Ari Emanuel" })
represented_actors = Actor.where({ "agent_id" => agent["id"] })
for actor in represented_actors
  puts actor["name"]
end
