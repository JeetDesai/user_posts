class Api::V1::UsersController < ApplicationController
  def index
    @users = User.includes(:posts).order(:created_at)
                                .page(params[:page])
                                .per(params[:per_page] || 25)
    render json: @users, each_serializer: UserSerializer, meta: pagination_dict(@users)
  end

  def create
    @user = UserFactory.new(user: nil, full_name: user_params[:full_name], email: user_params[:email]).upsert
    if @user.present?
      render json: @user, serializer: UserSerializer, status: :created
    else
      render json: { errors: ['Failed to create user'] }, status: :unprocessable_entity
    end
  end

  def update
    @user = UserFactory.new(user: user, full_name: user_params[:full_name], email: user_params[:email]).upsert
    if @user.present?
      render json: @user, serializer: UserSerializer
    else
      render json: { errors: ['Failed to update user'] }, status: :unprocessable_entity
    end
  end

  def destroy
    if user.destroy
      head :no_content
    else
      render json: { errors: ['Failed to delete user'] }, status: :unprocessable_entity
    end
  end

  private

  def user
    @user ||= User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:full_name, :email)
  end

  def pagination_dict(collection)
    {
      current_page: collection.current_page,
      next_page: collection.next_page,
      prev_page: collection.prev_page,
      total_pages: collection.total_pages,
      total_count: collection.total_count
    }
  end
end
