class User < ApplicationRecord
  has_secure_password validations: false

  validates :username, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true

  has_many :user_actions
  has_many :actions, through: :user_actions

  has_many :friendships, class_name: "Friend", foreign_key: "user_id", dependent: :destroy
  has_many :friends, through: :friendships, source: :friend
  has_many :likes
  has_one_attached :profile_image, service: :b2
end
