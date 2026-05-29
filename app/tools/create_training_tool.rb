class CreateTrainingTool < RubyLLM::Tool
  description "Créé un entrainement pour l'utilisateur connecté avec les informations de la conversation si l'utilisateur l'a demandé."
  param :training_name, desc: "Trois à quatre mots pour décrire l'entrainement."
  param :training_time, desc: "La durée de l'entraînement.", type: :integer
  param :training_level, desc: "Le niveau de l'entrainement : débutant, intermédiaire ou expert."
  param :training_calories, desc: "Le nombre de calories que l'entraînement va permettre de brûler.", type: :integer
  param :training_body_zone, desc: "Les parties du corps que l'entraînement va cibler."
  param :training_type, desc: "Le type de sport de l'entrainement."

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
