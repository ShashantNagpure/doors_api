# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# users = [
#   { username: "alice", email: "alice@example.com" },
#   { username: "bob", email: "bob@example.com" },
#   { username: "carol", email: "carol@example.com" },
#   { username: "dave", email: "dave@example.com" },
#   { username: "eve", email: "eve@example.com" }
# ]

# users.each do |user_attrs|
#   User.create!(
#     user_attrs.merge(
#       password: "password",
#       password_confirmation: "password"
#     )
#   )
# end

# alice = User.find_by(username: "alice")
# bob = User.find_by(username: "bob")
# carol = User.find_by(username: "carol")
# dave = User.find_by(username: "dave")
# eve = User.find_by(username: "eve")

# Friend.create(user: alice, friend: bob)
# Friend.create(user: alice, friend: carol)
# Friend.create(user: dave, friend: eve)

actions = [
  { name: "Meditation", description: "10 minutes of meditation", score: 10 },
  { name: "Workout", description: "30-minute workout", score: 20 },
  { name: "Helped a friend", description: "Provided support to a friend", score: 15 },
  { name: "Read a book", description: "Read for 30 minutes", score: 12 },
  { name: "Donated", description: "Donated to charity", score: 25 }
]

actions.each do |attrs|
  Action.find_or_create_by!(description: attrs[:description]) do |action|
    action.name = attrs[:name]
    action.score = attrs[:score]
    action.category = 0
  end
end
