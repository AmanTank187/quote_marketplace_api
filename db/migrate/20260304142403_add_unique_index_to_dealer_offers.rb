class AddUniqueIndexToDealerOffers < ActiveRecord::Migration[8.1]
  def change
    add_index :dealer_offers, [ :quote_request_id, :dealer_id ], unique: true
  end
end
