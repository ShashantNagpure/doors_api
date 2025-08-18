class Post < ApplicationRecord
  belongs_to :to_user, class_name: "User"
  belongs_to :from_user, class_name: "User"
  belongs_to :user_action, class_name: "UserAction"
  has_many :likes

  validates :to_user, presence: true
  validates :from_user, presence: true
  validates :user_action, presence: true

  def liked_by?(user)
    likes.active.exists?(user_id: user.id)
  end
end
