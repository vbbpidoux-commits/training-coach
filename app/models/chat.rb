class Chat < ApplicationRecord
  belongs_to :user
  has_many :messages, dependent: :destroy
  has_one :training, dependent: :destroy

  validates :title, presence: true

  # Donne un titre par défaut si vide
  before_validation :set_default_title

  def generate_title_from_first_message
    "TODO"
  end

  private

  def set_default_title
    self.title ||= "Session du #{I18n.l(Time.current, format: :short)}"
  end
end
