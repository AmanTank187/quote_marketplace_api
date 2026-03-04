class User < ApplicationRecord
  enum :role, {
    buyer: "buyer",
    dealer: "dealer"
  }

  validates :name, presence: true
  validates :role, presence: true

  has_many :quote_requests, foreign_key: :buyer_id
  has_many :dealer_offers, foreign_key: :dealer_id
end
