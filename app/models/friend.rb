class Friend < ApplicationRecord
  belongs_to :user
  belongs_to :friend, class_name: "User"

  # Callbacks
  after_create :create_mutual_friendship
  after_destroy :remove_mutual_friendship

  private

  def create_mutual_friendship
    unless Friend.exists?(user_id: friend_id, friend_id: user_id)
      Friend.create(user_id: friend_id, friend_id: user_id)
    end
  end

  def remove_mutual_friendship
    mutual_friendship = Friend.find_by(user_id: friend_id, friend_id: user_id)
    mutual_friendship&.destroy
  end
end
