class Chat < ApplicationRecord
  belongs_to :user
  has_many :messages, dependent: :destroy
  has_one :training, dependent: :destroy

  validates :title, presence: true

  DEFAULT_TITLE = "🤖 Nouveau Chat"
  TITLE_PROMPT = <<~PROMPT
    Génère un titre court et descriptif de 3 à 6 mots qui synthétise la question de l'utilisateur pour une conversation.
  PROMPT

  def generate_title_from_first_message
    return unless title == DEFAULT_TITLE

    first_user_message = messages.where(role: "user").order(:created_at).first
    return if first_user_message.nil?

    response = RubyLLM.chat.with_instructions(TITLE_PROMPT).ask(first_user_message.content)
    update(title: response.content)
  end


end
