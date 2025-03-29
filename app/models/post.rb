class Post < ApplicationRecord
  belongs_to :to_user, class_name: "User"
  belongs_to :from_user, class_name: "User"
  belongs_to :user_action, class_name: "UserAction"

  validates :to_user, presence: true
  validates :from_user, presence: true
  validates :user_action, presence: true
end
