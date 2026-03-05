class UserFactory
  def initialize(user:, full_name:, email:)
    @user = user || User.new
    @full_name = full_name
    @email = email
  end

  def upsert
    begin
      @user.full_name = @full_name
      @user.email = @email
      @user.save!
      @user
    rescue ActiveRecord::RecordInvalid => e
      Rails.logger.error("Failed to upsert user: #{e.record.errors.full_messages.join(', ')}")
      nil
    end
  end
end
