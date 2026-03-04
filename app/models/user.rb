class User < ApplicationRecord
  has_many :quote_requests
end
