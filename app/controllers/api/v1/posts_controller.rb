class Api::V1::PostsController < ApplicationController
  def index
    @posts = @user.posts.order(:created_at)
                       .page(params[:page])
                       .per(params[:per_page] || 25)
    render json: @posts, each_serializer: PostSerializer, meta: pagination_dict(@posts
  end

  def create
    @post = PostFactory.new(post: nil, user: user, post_params: post_params).upsert
    if @post.present?
      render json: @post, serializer: PostSerializer, status: :created
    else
      render json: { errors: ['Failed to create post'] }, status: :unprocessable_entity
    end
  end

  def update
    @post = PostFactory.new(post: post, user: user, post_params: post_params).upsert
    if @post.present?
      render json: @post, serializer: PostSerializer
    else
      render json: { errors: ['Failed to update post'] }, status: :unprocessable_entity
    end
  end

  def destroy
    if post.destroy
      head :no_content
    else
      render json: { errors: ['Failed to delete post'] }, status: :unprocessable_entity
    end
  end

  private

  def user
    @user ||= User.find(params[:user_id])
  end

  def post
    @post ||= user.posts.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :content, :slug, :status)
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
