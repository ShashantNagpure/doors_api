class UserActionsController < ApplicationController
  before_action :set_action, only: [ :add_action ]
  before_action :set_user_action, only: [ :remove_action ]

  # GET /user_actions - List all actions of the current user
  def index
    user_actions = current_user.user_actions
    render json: user_actions
  end

  # POST /actions/:action_id - Assign an action to the current user
  def add_action
    current_user.actions << @action unless current_user.actions.exists?(@action.id)
    render json: { message: "Action assigned successfully" }, status: :created
  end

  # DELETE /actions/:user_action_id - Remove a user action from the current user
  def remove_action
    if current_user.user_actions.exists?(@user_action.id)
      current_user.actions.delete(@user_action.action)
      render json: { message: "User Action removed successfully" }, status: :ok
    else
      render json: { error: "User Action not found for user" }, status: :not_found
    end
  end

  private

  def set_action
    @action = Action.find(params[:action_id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Action not found" }, status: :not_found
  end

  def set_user_action
    @user_action = current_user.user_actions.find_by(id: params[:user_action_id])
    render json: { error: "User Action not found" }, status: :not_found unless @user_action
  end
end
