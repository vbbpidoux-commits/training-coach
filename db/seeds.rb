require "open-uri"
# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
require "open-uri"


puts "Cleaning database..."
Message.destroy_all
Training.destroy_all
Chat.destroy_all
Profile.destroy_all
User.destroy_all

puts "Creating users..."

users_data = [
  { email: "alice@example.com",   first_name: "Alice",   last_name: "Martin",  password: "123456" },
  { email: "bob@example.com",     first_name: "Bob",     last_name: "Dupont",  password: "123456" },
  { email: "camille@example.com", first_name: "Camille", last_name: "Leroy",   password: "123456" },
  { email: "david@example.com",   first_name: "David",   last_name: "Bernard", password: "123456" },
  { email: "emma@example.com",    first_name: "Emma",    last_name: "Petit",   password: "123456" },
  { email: "felix@example.com",   first_name: "Félix",   last_name: "Moreau",  password: "123456" },
  { email: "grace@example.com",   first_name: "Grace",   last_name: "Simon",   password: "123456" },
  { email: "hugo@example.com",    first_name: "Hugo",    last_name: "Laurent", password: "123456" }
]

users = users_data.map { |data| User.create!(data) }
alice, bob, camille, david, emma, felix, grace, hugo = users

puts "Attaching avatars..."
users.each_with_index do |user, i|
  file = URI.parse("https://i.pravatar.cc/150?img=#{i + 1}").open
  user.avatar.attach(io: file, filename: "avatar_#{i + 1}.jpg", content_type: "image/jpeg")
end

puts "Creating profiles..."

profiles_data = [
  { user: alice,   age: 28, weight: 62.0, height: 168, sexe: "female", goal: "lose weight",       user_level: "beginner",     coach_profile: "motivating" },
  { user: bob,     age: 35, weight: 85.0, height: 182, sexe: "male",   goal: "build muscle",      user_level: "intermediate", coach_profile: "strict"     },
  { user: camille, age: 22, weight: 58.0, height: 165, sexe: "female", goal: "stay fit",          user_level: "beginner",     coach_profile: "friendly"   },
  { user: david,   age: 42, weight: 92.0, height: 178, sexe: "male",   goal: "lose weight",       user_level: "beginner",     coach_profile: "motivating" },
  { user: emma,    age: 30, weight: 65.0, height: 170, sexe: "female", goal: "improve endurance", user_level: "intermediate", coach_profile: "strict"     },
  { user: felix,   age: 26, weight: 78.0, height: 185, sexe: "male",   goal: "build muscle",      user_level: "advanced",     coach_profile: "strict"     },
  { user: grace,   age: 38, weight: 70.0, height: 172, sexe: "female", goal: "stay fit",          user_level: "intermediate", coach_profile: "friendly"   },
  { user: hugo,    age: 19, weight: 72.0, height: 180, sexe: "male",   goal: "improve endurance", user_level: "advanced",     coach_profile: "motivating" }
]

profiles_data.each { |data| Profile.create!(data) }

puts "Creating chats..."

chat_alice   = Chat.create!(title: "Programme perte de poids", user: alice)
chat_bob     = Chat.create!(title: "Séance full body",         user: bob)
chat_camille = Chat.create!(title: "Maintien forme débutante", user: camille)
chat_david   = Chat.create!(title: "Remise en forme douce",    user: david)
chat_emma    = Chat.create!(title: "Endurance cardio",         user: emma)
chat_felix   = Chat.create!(title: "Hypertrophie avancée",     user: felix)
chat_grace   = Chat.create!(title: "Fitness intermédiaire",    user: grace)
chat_hugo    = Chat.create!(title: "Programme athlétisme",     user: hugo)

puts "Creating messages..."

[
  [chat_alice,   "Je veux perdre du poids, par où commencer ?",      "Commençons par 3 séances cardio légères cette semaine."],
  [chat_bob,     "Génère-moi une séance full body.",                  "Voici : squats, pompes, tractions et gainage."],
  [chat_camille, "Je veux rester en forme sans me blesser.",          "Parfait, on va alterner yoga et cardio doux."],
  [chat_david,   "Je n'ai pas fait de sport depuis 2 ans.",           "On commence doucement : marche rapide + étirements."],
  [chat_emma,    "Je veux courir un 10km dans 2 mois.",               "On va construire ta base aérobie progressivement."],
  [chat_felix,   "Je cherche à prendre de la masse musculaire.",      "Programme en 4 jours : push/pull/legs/full body."],
  [chat_grace,   "J'aimerais tonifier sans prendre de volume.",       "On va miser sur des circuits légers à haute répétition."],
  [chat_hugo,    "Je veux améliorer ma vitesse et mon explosivité.",  "On intègre du fractionné et de la pliométrie."]
].each do |chat, user_msg, assistant_msg|
  Message.create!(chat: chat, role: "user",      content: user_msg)
  Message.create!(chat: chat, role: "assistant", content: assistant_msg)
end

puts "Creating trainings..."

[
  { name: "Cardio léger",       time: 30, calories: 250, training_level: "beginner",     training_type: "cardio",   body_zone: "full body",  chat: chat_alice,   completed: true  },
  { name: "HIIT Abdos",         time: 20, calories: 200, training_level: "beginner",     training_type: "hiit",     body_zone: "core",       chat: chat_alice,   completed: false },
  { name: "Full Body Strength", time: 60, calories: 450, training_level: "intermediate", training_type: "strength", body_zone: "full body",  chat: chat_bob,     completed: false },
  { name: "Upper Body",         time: 45, calories: 350, training_level: "intermediate", training_type: "strength", body_zone: "upper body", chat: chat_bob,     completed: true  },
  { name: "Yoga doux",          time: 45, calories: 150, training_level: "beginner",     training_type: "yoga",     body_zone: "full body",  chat: chat_camille, completed: true  },
  { name: "Marche rapide",      time: 40, calories: 180, training_level: "beginner",     training_type: "cardio",   body_zone: "lower body", chat: chat_david,   completed: false },
  { name: "Fractionné 30/30",   time: 35, calories: 380, training_level: "intermediate", training_type: "hiit",     body_zone: "full body",  chat: chat_emma,    completed: true  },
  { name: "Squat & Deadlift",   time: 70, calories: 500, training_level: "advanced",     training_type: "strength", body_zone: "lower body", chat: chat_felix,   completed: false },
  { name: "Circuit toning",     time: 50, calories: 300, training_level: "intermediate", training_type: "circuit",  body_zone: "full body",  chat: chat_grace,   completed: true  },
  { name: "Sprint pliométrie",  time: 45, calories: 420, training_level: "advanced",     training_type: "hiit",     body_zone: "lower body", chat: chat_hugo,    completed: false }
].each { |data| Training.create!(data) }

puts "Attaching training images..."
training_images = {
  "cardio"   => "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=600",
  "hiit"     => "https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=600",
  "strength" => "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=600",
  "yoga"     => "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=600",
  "circuit"  => "https://images.unsplash.com/photo-1549060279-7e168fcee0c2?w=600"
}

Training.all.each do |training|
  url = training_images[training.training_type]
  next unless url
  file = URI.parse(url).open
  training.image.attach(io: file, filename: "#{training.training_type}.jpg", content_type: "image/jpeg")
end

puts "Done! #{User.count} users, #{Profile.count} profiles, #{Chat.count} chats, #{Message.count} messages, #{Training.count} trainings."
