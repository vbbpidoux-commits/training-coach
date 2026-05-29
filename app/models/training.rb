class Training < ApplicationRecord
  belongs_to :chat
  has_one_attached :image
end
