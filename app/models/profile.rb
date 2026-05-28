class Profile < ApplicationRecord
  belongs_to :user

  validates :age, presence: true, numericality: { greater_than: 0, less_than: 120 }
  validates :weight, presence: true, numericality: { greater_than: 0 }
  validates :goal, presence: true
end
