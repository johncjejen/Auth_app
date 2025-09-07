class Api::V1::UsersController < ApplicationController
  before_action :authenticate_user_from_token!
  before_action :ensure_admin!, except: [:show]
  before_action :set_user, only: [:show, :update, :destroy]

  def index
    @users = User.all
    render json: {
      users: @users.map do |user|
        {
          id: user.id,
          email: user.email,
          role: user.role,
          created_at: user.created_at
        }
      end
    }, status: :ok
  end

  def show
    render json: {
      user: {
        id: @user.id,
        email: @user.email,
        role: @user.role,
        created_at: @user.created_at
      }
    }, status: :ok
  end

  def update
    if @user.update(user_params)
      render json: {
        message: 'User updated successfully',
        user: {
          id: @user.id,
          email: @user.email,
          role: @user.role
        }
      }, status: :ok
    else
      render json: {
        message: 'User could not be updated',
        errors: @user.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  def destroy
    if @user.destroy
      render json: {
        message: 'User deleted successfully'
      }, status: :ok
    else
      render json: {
        message: 'User could not be deleted',
        errors: @user.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: {
      message: 'User not found'
    }, status: :not_found
  end

  def user_params
    params.require(:user).permit(:email, :role)
  end

  def ensure_admin!
    unless current_user&.admin?
      render json: {
        message: 'Access denied. Admin privileges required.'
      }, status: :forbidden
    end
  end
end
