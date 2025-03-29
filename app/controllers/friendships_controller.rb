class FriendshipsController < ApplicationController
  before_action :set_user, only: [ :index, :add_friend, :remove_friend ]
  before_action :set_friend, only: [ :add_friend, :remove_friend ]

  # GET /users/:user_id/friends - List all friends of a user
  def index
    friends = @user.friends
    render json: friends
  end

  # POST /users/:user_id/friends/:friend_id - Add a friend
  def add_friend
    if @user.friends.include?(@friend)
      render json: { error: "Already friends" }, status: :unprocessable_entity
    else
      @user.friends << @friend
      render json: { message: "Friend added successfully" }, status: :created
    end
  end

  # DELETE /users/:user_id/friends/:friend_id - Remove a friend
  def remove_friend
    if @user.friends.include?(@friend)
      @user.friends.destroy(@friend)
      render json: { message: "Friend removed successfully" }, status: :ok
    else
      render json: { error: "Not friends" }, status: :not_found
    end
  end

  private

  def set_user
    @user = User.find(params[:user_id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "User not found" }, status: :not_found
  end

  def set_friend
    @friend = User.find(params[:friend_id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Friend not found" }, status: :not_found
  end
end
