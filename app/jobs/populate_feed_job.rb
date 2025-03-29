class PopulateFeedJob < ApplicationJob
  queue_as :default

  def perform(from_user_id, user_action_id)
    from_user = User.find(from_user_id)
    user_action = UserAction.find(user_action_id)

    # Fetch all friends of the user
    friend_ids = Friend.where(user_id: from_user_id).pluck(:friend_id)

    # Insert posts for each friend
    friend_ids.each do |to_user_id|
      Post.create!(
        to_user_id: to_user_id,
        from_user_id: from_user.id,
        user_action_id: user_action.id
      )
    end
  end
end
