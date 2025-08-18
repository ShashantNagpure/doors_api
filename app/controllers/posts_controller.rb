class PostsController < BaseController
  def feed
    Rails.logger.info "API Request Received with params: #{params.permit!.to_h}"
    limit = (params[:limit] || 10).to_i
    next_cursor = params[:next_cursor]
    latest_cursor = params[:latest_cursor]

    posts = Post.where(to_user_id: current_user.id)

    posts = posts.where("created_at < ?", Time.parse(next_cursor)) if next_cursor.present?
    posts = posts.where("created_at > ?", Time.parse(latest_cursor) + 0.001) if latest_cursor.present?

    posts = posts
              .includes(:from_user, :to_user, user_action: :action)
              .order(created_at: :desc)
              .limit(limit)

    render json: {
      posts: posts.map { |post|
        {
          id: post.id,
          from_user: {
            id: post.from_user.id,
            username: post.from_user.username,
            email: post.from_user.email,
            profile_image_url: post.from_user.profile_image.attached? ? url_for(post.from_user.profile_image) : nil
          },
          to_user: {
            id: post.to_user.id,
            username: post.to_user.username,
            email: post.to_user.email
          },
          action: {
            id: post.user_action.action.id,
            name: post.user_action.action.name,
            description: post.user_action.action.description,
            score: post.user_action.action.score,
            category: post.user_action.action.category
          },
          action_performed_at: post.user_action.created_at,
          created_at: post.created_at,
          likes_count: post.likes_count
        }
      },
      next_cursor: posts.last&.created_at,
      latest_cursor: posts.first&.created_at
    }
  end
end
