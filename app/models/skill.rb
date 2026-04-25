class Skill < ApplicationRecord
  scope :by_category, ->(cat) { where(category: cat) }
  scope :ordered, -> { order(proficiency: :desc) }

  validates :name, :category, presence: true
end
