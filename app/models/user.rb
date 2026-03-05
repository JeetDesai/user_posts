class User < ApplicationRecord
  has_many :posts, dependent: :destroy

  validates :full_name, :email, presence: true
  validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }

  # After create we can initiate email to notify user about account creation.
end
