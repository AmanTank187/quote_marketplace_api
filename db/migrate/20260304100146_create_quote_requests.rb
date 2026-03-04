class CreateQuoteRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :quote_requests do |t|
      t.references :buyer, null: false, foreign_key: { to_table: :users }
      t.references :car, null: false, foreign_key: true

      t.timestamps
    end
  end
end
