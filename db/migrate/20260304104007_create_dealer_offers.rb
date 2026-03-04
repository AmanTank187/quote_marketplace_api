class CreateDealerOffers < ActiveRecord::Migration[8.1]
  def change
    create_table :dealer_offers do |t|
      t.references :quote_request, null: false, foreign_key: true
      t.references :dealer, null: false, foreign_key: { to_table: :users }
      t.integer :price_pence, null: false

      t.timestamps
    end

    add_check_constraint :dealer_offers,
      "price_pence > 0",
      name: "dealer_offers_price_positive"
  end
end
