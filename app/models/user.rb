class User < ApplicationRecord
  has_secure_password
  has_many :posts

  # Challenge: ensure email uniqueness
  validates :email, uniqueness: true
end
