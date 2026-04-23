class Post < ApplicationRecord
  scope :published, -> { where(published: true) }
  validates :title, :body, presence: true
end
