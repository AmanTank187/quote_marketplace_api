FactoryBot.define do
  factory :dealer_offer do
    association :quote_request, factory: :quote_request
    association :dealer, factory: :user, role: "dealer"
    price_pence { 1 }
  end
end
