class Page < ApplicationRecord
  self.table_name = "chats"

  acts_as_chat

  belongs_to :user
  has_many :messages, foreign_key: "chat_id", dependent: :destroy  # ← ajout foreign_key

  validates :title, presence: true

  before_validation :set_default_title

  def system_prompt
    "Tu es un coach sportif bienveillant. Réponds en français de manière concise."
  end

  private

  def set_default_title
    self.title ||= "Session du #{Time.current.strftime('%d/%m à %Hh%M')}"
  end
end
