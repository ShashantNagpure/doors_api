class UserAction < ApplicationRecord
  belongs_to :user
  belongs_to :action

  has_many :posts
  after_create :enqueue_feed_population

  private

  def enqueue_feed_population
    PopulateFeedJob.perform_later(self.user_id, self.id)
  end
end
