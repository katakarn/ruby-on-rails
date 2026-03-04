class Post < ApplicationRecord
  scope :recent_first, -> { order(created_at: :desc) }

  validates :title, presence: true
  validates :body, presence: true
end
