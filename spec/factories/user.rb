FactoryBot.define do
  factory :user do
    name { Faker::Games::LeagueOfLegends.champion }
    role { :buyer }
  end
end
