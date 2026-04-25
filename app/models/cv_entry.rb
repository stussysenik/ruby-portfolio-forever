class CvEntry < ApplicationRecord
  scope :work, -> { where(entry_type: "work").order(sort_order: :asc) }
  scope :education, -> { where(entry_type: "education").order(sort_order: :asc) }
  scope :award, -> { where(entry_type: "award").order(sort_order: :asc) }

  validates :title, :entry_type, presence: true
end
