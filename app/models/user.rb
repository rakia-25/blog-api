class User < ApplicationRecord
  has_secure_password   # fourni par bcrypt
  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end
