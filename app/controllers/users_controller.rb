class UsersController < BaseController
  # GET /users/me
  def show
    render json: current_user_json
  end

  # PATCH/PUT /users/me
  def update
    if current_user.update(user_params)
      render json: current_user_json
    else
      render json: { errors: current_user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH /users/me/profile_image
  def update_profile_image
    if params[:profile_image].present?
      current_user.profile_image.attach(params[:profile_image])
      render json: {
        message: "Profile image updated successfully",
        image_url: url_for(current_user.profile_image)
      }
    else
      render json: { error: "No image provided" }, status: :unprocessable_entity
    end
  end

  private

  # Strong params for user update/create
  def user_params
    params.require(:user).permit(:username, :password, :password_confirmation)
  end

  def current_user_json
    current_user.as_json(only: [ :id, :username, :email, :auth0_id ]).merge(
      profile_image_url: current_user.profile_image.attached? ? url_for(current_user.profile_image) : nil
    )
  end
end
