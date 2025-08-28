# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
User.destroy_all
Post.destroy_all
Comment.destroy_all

user1 = User.create!(name: "Amina", email: "amina@mail.com", password: "password", bio: "Développeuse Rails")
user2 = User.create!(name: "Oumar", email: "oumar@mail.com", password: "password", bio: "Fan d'Angular")

post1 = user1.posts.create!(title: "Mon premier post", body: "Ceci est mon premier post sur le blog.", published: true)
post2 = user2.posts.create!(title: "Angular + Rails", body: "Explication de l’intégration...", published: false)

post1.comments.create!(body: "Super intéressant !", user: user2)
post2.comments.create!(body: "Hâte de lire la suite", user: user1)
