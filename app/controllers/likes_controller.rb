class LikesController < ApplicationController
  def create
    like = Like.find_or_initialize_by(user_id: params[:user_id], post_id: params[:post_id])

    if like.deleted?
      like.restore
      render json: { status: "restored" }
    elsif like.new_record?
      like.save
      render json: { status: "created" }
    else
      render json: { status: "already liked" }
    end
  end

  def destroy
    like = Like.find_by(user_id: params[:user_id], post_id: params[:post_id], deleted_at: nil)
    if like
      like.soft_delete
      render json: { status: "soft_deleted" }
    else
      render json: { status: "not_found" }, status: :not_found
    end
  end
end
