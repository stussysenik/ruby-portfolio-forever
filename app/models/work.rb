class Work < ApplicationRecord
  scope :published, -> { where(published: true) }
  scope :featured, -> { where.not(featured: [ nil, "" ]) }
  scope :by_year, -> { order(year: :desc, month: :desc) }

  validates :title, presence: true
end
