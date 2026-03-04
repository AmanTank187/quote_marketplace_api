class DealerOffer < ApplicationRecord
  belongs_to :quote_request
  belongs_to :dealer, class_name: "User"

  validate :dealer_must_be_dealer

  def dealer_must_be_dealer
    errors.add(:dealer, "must be a dealer") unless dealer&.dealer?
  end
end
