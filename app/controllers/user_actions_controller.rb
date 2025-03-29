class UserActionsController < ApplicationController
  before_action :set_user, only: [ :index, :add_action, :remove_action ]
  before_action :set_action, only: [ :add_action ]
  before_action :set_user_action, only: [ :remove_action ]

  # GET /users/:user_id/user_actions - List all actions of a user
  def index
    user_actions = @user.user_actions
    render json: user_actions
  end

  # POST /users/:user_id/actions/:action_id - Assign an action to a user
  def add_action
      @user.actions << @action
      render json: { message: "Action assigned successfully" }, status: :created
  end

  # DELETE /users/:user_id/actions/:user_action_id - Remove a user action from a user
  def remove_action
    if @user.actions.include?(@user_action)
      @user.actions.delete(@user_action)
      render json: { message: "User Action removed successfully" }, status: :ok
    else
      render json: { error: "User Action not found for user" }, status: :not_found
    end
  end

  private

  def set_user
    @user = User.find(params[:user_id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "User not found" }, status: :not_found
  end

  def set_action
    @action = Action.find(params[:action_id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Action not found" }, status: :not_found
  end

  def set_user_action
    @user_action = UserAction.find(params[:user_action_id])
  end
end
