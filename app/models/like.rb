class Like < ApplicationRecord
  belongs_to :user
  belongs_to :post, counter_cache: true

  scope :active, -> { where(deleted_at: nil) }

  def soft_delete
    update(deleted_at: Time.current)
    post.decrement!(:likes_count) if post.likes_count > 0
  end

  def restore
    update(deleted_at: nil)
    post.increment!(:likes_count)
  end

  def deleted?
    deleted_at.present?
  end
end
