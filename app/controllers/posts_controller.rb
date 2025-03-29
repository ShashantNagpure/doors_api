class PostsController < ApplicationController
  def feed
    Rails.logger.info "API Request Received with params: #{params.permit!.to_h}"
    user = User.find(params[:user_id])
    limit = (params[:limit] || 10).to_i
    next_cursor = params[:next_cursor]  # For scrolling down (older posts)
    latest_cursor = params[:latest_cursor]  # For scrolling up (newer posts)

    posts = Post.where(to_user_id: user.id)

    # Fetch older posts if next_cursor is provided
    posts = posts.where("created_at < ?", Time.parse(next_cursor)) if next_cursor.present?

    # Fetch newer posts if latest_cursor is provided
    posts = posts.where("created_at > ?", Time.parse(latest_cursor) + 0.001) if latest_cursor.present?

    posts = posts.order(created_at: :desc).limit(limit)

    render json: {
      posts: posts.as_json(only: [ :id, :from_user_id, :to_user_id, :user_action_id, :created_at ]),
      next_cursor: posts.last&.created_at,   # For scrolling down
      latest_cursor: posts.first&.created_at # For scrolling up
    }
  end
end
