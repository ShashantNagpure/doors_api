class ActionsController < ApplicationController
  before_action :set_action, only: [ :show, :update, :destroy ]

  # GET /actions
  def index
    actions = Action.all
    render json: actions
  end

  # GET /actions/:id
  def show
    render json: @action
  end

  # POST /actions
  def create
    puts params[:action_object].inspect
    action = Action.new(action_params)
    if action.save
      render json: { message: "Action created successfully", user: action }, status: :created
    else
      render json: { errors: action.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /actions/:id
  def update
    if @action.update(action_params)
      render json: @action
    else
      render json: { errors: @action.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /actions/:id
  def destroy
    @action.destroy
    head :no_content
  end

  private

  def set_action
    @action = Action.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Action not found" }, status: :not_found
  end

  def action_params
    params.require(:action_object).permit(:name, :description, :score, :category)
  end
end
