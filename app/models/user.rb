class User < ApplicationRecord
  enum role: {
    buyer: "buyer",
    dealer: "dealer"
  }

  has_many :quote_requests, foreign_key: :buyer_id
end
