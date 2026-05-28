class CreateTrainingTool < RubyLLM::Tool
  description "Creates a training for the current user with the conversation informations."
  param :chat_id, desc: "The ID of the chat", type: :integer
  param :training_name, desc: "3 to 4 words to describe the training"

  def execute(chat_id:, training_name:)
    chat = Chat.find(chat_id)
    ticket = Training.create!(
      chat: chat,
      name: training_name
    )
    rescue ActiveRecord::RecordNotFound
      { error: "Chat not found" }
    rescue ActiveRecord::RecordInvalid => e
      { error: e.message }
  end
end
