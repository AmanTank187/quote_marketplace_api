FactoryBot.define do
  factory :dealer_offer do
    quote_request { nil }
    dealer { nil }
    price_pence { 1 }
  end
end
