class User < ApplicationRecord
  has_many :quote_requests, foreign_key: :buyer_id
end
