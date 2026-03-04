class AddUniqueIndexToDealerOffers < ActiveRecord::Migration[8.1]
  def change
    add_index :dealer_offers, [ :dealer_id, :quote_request_id ], unique: true
  end
end
