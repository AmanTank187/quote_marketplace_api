# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_03_04_142403) do
  create_table "cars", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "make", null: false
    t.string "model", null: false
    t.datetime "updated_at", null: false
  end

  create_table "dealer_offers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "dealer_id", null: false
    t.integer "price_pence", null: false
    t.integer "quote_request_id", null: false
    t.datetime "updated_at", null: false
    t.index ["dealer_id"], name: "index_dealer_offers_on_dealer_id"
    t.index ["quote_request_id", "dealer_id"], name: "index_dealer_offers_on_quote_request_id_and_dealer_id", unique: true
    t.index ["quote_request_id"], name: "index_dealer_offers_on_quote_request_id"
    t.check_constraint "price_pence > 0", name: "dealer_offers_price_positive"
  end

  create_table "quote_requests", force: :cascade do |t|
    t.integer "buyer_id", null: false
    t.integer "car_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["buyer_id"], name: "index_quote_requests_on_buyer_id"
    t.index ["car_id"], name: "index_quote_requests_on_car_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.string "role", default: "buyer", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "dealer_offers", "quote_requests"
  add_foreign_key "dealer_offers", "users", column: "dealer_id"
  add_foreign_key "quote_requests", "cars"
  add_foreign_key "quote_requests", "users", column: "buyer_id"
end
