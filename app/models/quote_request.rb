class QuoteRequest < ApplicationRecord
  belongs_to :buyer, class_name: "User"
  belongs_to :car

  validate :buyer_must_be_buyer

  def buyer_must_be_buyer
    errors.add(:buyer, "must be a buyer") unless buyer&.buyer?
  end
end
