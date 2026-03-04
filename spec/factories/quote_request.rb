FactoryBot.define do
  factory :quote_request do
    association :buyer, factory: :user, role: "buyer"
    association :car, factory: :car
  end
end
