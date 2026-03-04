class DealerOffer < ApplicationRecord
  belongs_to :quote_request
  belongs_to :dealer, class_name: "User"

  validate :dealer_must_be_dealer
  validates :price_pence, numericality: { greater_than: 0 }

  def dealer_must_be_dealer
    errors.add(:dealer, "must be a dealer") unless dealer&.dealer?
  end
end
