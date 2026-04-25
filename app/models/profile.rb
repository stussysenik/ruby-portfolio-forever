class Profile < ApplicationRecord
  validates :name, presence: true

  def self.current
    first_or_create(name: "Stüssy Senik")
  end
end
