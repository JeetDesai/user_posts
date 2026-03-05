class Post < ApplicationRecord
  belongs_to :user

  validates :title, :status, :slug, presence: true
  validates :slug, uniqueness: true
  validates :status, inclusion: { in: %w[draft published archived] }
end
