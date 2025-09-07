class Api::V1::Auth::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  before_action :configure_devise_mapping

  def create
    user = User.new(user_params)
    
    if user.save
      render json: {
        message: 'User created successfully',
        user: {
          id: user.id,
          email: user.email,
          role: user.role
        }
      }, status: :created
    else
      render json: {
        message: 'User could not be created',
        errors: user.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  def configure_devise_mapping
    request.env['devise.mapping'] = Devise.mappings[:user]
  end

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :role)
  end

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: {
        message: 'Signed up successfully',
        user: {
          id: resource.id,
          email: resource.email,
          role: resource.role
        }
      }, status: :created
    else
      render json: {
        message: 'User could not be created',
        errors: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end
end
