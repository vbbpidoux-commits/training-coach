class CreateTrainingTool < RubyLLM::Tool
  description "Creates a training for the current user with the conversation informations."
  param :training_name, desc: "3 to 4 words to describe the training"
  param :training_time, desc: "The training's duration", type: :integer
  param :training_level, desc: "The a level of difficulty for the training like beginner, indermediate, expert"
  param :training_calories, desc: "The number of calories that this training will burn", type: :integer
  param :training_body_zone, desc: "The part or parts of the body the training will target"
  param :training_type, desc: "The type of sport for this training"

  def initialize(chat:)
    @chat = chat
  end

  def execute(training_name:, training_time:, training_level:, training_calories:, training_body_zone:, training_type:)
    ticket = Training.create!(
      chat: @chat,
      name: training_name,
      time: training_time,
      training_level: training_level,
      calories: training_calories,
      body_zone: training_body_zone,
      training_type: training_type
    )

    { status: "created", training_id: ticket.id }
    rescue ActiveRecord::RecordNotFound
      { error: "Chat not found" }
    rescue ActiveRecord::RecordInvalid => e
      puts ":x: RecordInvalid: #{e.message}"  # :point_left:
      { error: e.message }
    rescue => e
      puts ":x: Unexpected error: #{e.message}"  # :point_left: catch tout le reste
      { error: e.message }
    end
end
