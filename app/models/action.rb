class Action < ApplicationRecord
  validates :description, presence: true, uniqueness: true
  validates :score, presence: true, numericality: { only_integer: true }

  has_many :user_actions
  has_many :users, through: :user_actions
end
