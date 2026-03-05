class PostFactory
  def initialize(post:, user:, post_params:)
    @post = post || Post.new
    @user = user
    @title = post_params[:title]
    @content = post_params[:content]
    @slug = post_params[:slug]
    @status = post_params[:status]
  end

  def upsert
    return nil unless @user
    begin
      @post.user = @user
      @post.title = @title
      @post.content = @content
      @post.slug = @slug
      @post.status = @status
      @post.save!
      @post
    rescue ActiveRecord::RecordInvalid => e
      Rails.logger.error("Failed to upsert post: #{e.record.errors.full_messages.join(', ')}")
      nil
    end
  end
end