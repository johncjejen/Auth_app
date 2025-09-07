class Api::V1::Auth::SessionsController < Devise::SessionsController
  respond_to :json

  before_action :configure_devise_mapping

  def create
    user = User.find_by(email: params[:user][:email])
    
    if user && user.valid_password?(params[:user][:password])
      # Generate JWT token manually since we're not using sessions
      token = JWT.encode(
        { 
          sub: user.id,
          exp: 1.day.from_now.to_i,
          iat: Time.current.to_i
        },
        Rails.application.secret_key_base
      )
      
      render json: {
        message: 'Login successful',
        user: {
          id: user.id,
          email: user.email,
          role: user.role
        },
        token: token
      }, status: :ok
    else
      render json: {
        message: 'Invalid email or password'
      }, status: :unauthorized
    end
  end

  def destroy
    # For JWT-based auth, logout is handled client-side by removing the token
    # We can optionally add the token to a denylist here if needed
    render json: {
      message: 'Logout successful'
    }, status: :ok
  end

  private

  def configure_devise_mapping
    request.env['devise.mapping'] = Devise.mappings[:user]
  end

  def respond_with(resource, _opts = {})
    token = request.env['warden-jwt_auth.token']
    render json: {
      message: 'Logged in successfully',
      user: {
        id: resource.id,
        email: resource.email,
        role: resource.role
      },
      token: token
    }, status: :ok
  end

  def respond_to_on_destroy
    render json: {
      message: 'Logged out successfully'
    }, status: :ok
  end
end