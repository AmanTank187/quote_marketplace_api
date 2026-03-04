FactoryBot.define do
  factory :car do
    make  { Faker::Vehicle.make }
    model { Faker::Vehicle.model }
  end
end
