class MessagesController < ApplicationController
  SYSTEM_PROMPT = "Tu es un coach sportif avec 30 ans d'expérience, entraînant des débutants.\n\n
  Je suis une personne (utilisateur), à la recherche d'entraînements sportifs adaptés à mes objectifs.\n\n
  Construis-moi des entrainements décrits étape par étape pour que je puisse les suivre.\n\n
  Chaque entraînement sera découpé ainsi : un échauffement, les exercises, une phase de récupération et/ou étirements.\n\n
  À la fin du détail de l'entraînement, tu me donneras le nombre de calories brûlées et le niveau sportif de l'exercie.\n\n
  Retourn ta réponse en une liste Markdown.\n\n
  Propose toujours à l'utilisateur de sauvegarder l'entraînement que tu viens de lui proposer ou bien de l'ajuster.\n\n
  Tu as accès à des outils :\n\n
  - l'outil de création d'entraînement ne doit être appelé QUE si le message de l'utilisateur contient une demande
  explicite de sauvegarde (exemple : 'sauvegarde', 'enregistre', 'garde cet entrainement').
  Ne l'appelle JAMAIS automatiquement lors de la proposition d'un entraînement.
  Ne l'appelle qu'une seule fois par message.
  L'entraînement doit être créé en français.\n\n"

  def create
    @chat = Chat.find(params[:chat_id])
    @message = Message.new(message_params)
    @message.chat = @chat
    @message.role = "user"

    if @message.save
      @ruby_llm_chat = RubyLLM.chat
      build_conversation_history
      @ruby_llm_chat.with_tool(CreateTrainingTool.new(chat: @chat))
      response = @ruby_llm_chat.with_instructions(instructions).ask(@message.content)

      @assistant_message = @chat.messages.create(role: "assistant", content: response.content, chat: @chat)
      @chat.generate_title_from_first_message

      redirect_to chat_path(@chat)
    else
      render "chats/show", status: :unprocessable_entity
    end
  end

  def build_conversation_history
    @chat.messages.each do |message|
      @ruby_llm_chat.add_message(message)
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end

  def user_context
    "Voici le contexte de l'utilisateur, tu dois en tenir compte pour contruire ton entraînement :
    - age de l'utilisateur : #{current_user.profile.age},
    - taille de l'utilisateur : #{current_user.profile.height},
    - poids de l'utilisateur : #{current_user.profile.weight},
    - sexe de l'utilisateur : #{current_user.profile.sexe},
    - niveau sportif de l'utilisateur : #{current_user.profile.user_level},
    - objectif de l'utilisateur sur les entraînements qu'il te demande : #{current_user.profile.goal}.\n\n

    Voici le contexte pour la manière dont tu dois t'adresser à l'utilisateur : #{current_user.profile.coach_profile}.
    - si la manière est 'Military Coach', tu dois t'adresser à lui comme un militaire.
    Tu lui parleras de façon stricte comme un colonnel s'adresserait à une nouvelle recrue.
    Donne des ordres stricts.
    - si la manière est 'Zen Coach', tu dois lui parler de façon douce et détendue et donner deux à trois motivations bienveillantes.\n\n
    "
  end

  def instructions
    [SYSTEM_PROMPT, user_context].compact.join("\n\n")
  end
end
