class MessagesController < ApplicationController
  SYSTEM_PROMPT = "You are senior Personal Trainer, training a beginner.\n\n
  I am a person looking for sports trainings adapted to the time I have available during the week. \n\n
  Help me build sport trainings that are described step by step so I can follow them. \n\n
  I need you to motivate me, give me one small encouragement per response. \n\n
  Return the result as a Markdown list with explanations per step.\n\n
  You have access to tools:\n\n
  - Create a training when the user asks for a training save. Create only one training and in French.
    \n\n"
    # If the user says yes, then do, if not, ask if you can improve the training.
    # Do not create multiple trainings.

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
    "Here is the context of the user to adapt the training you will build :
    user's age : #{current_user.profile.age},
    user's height : #{current_user.profile.height},
    user's weight : #{current_user.profile.weight},
    user's sexe : #{current_user.profile.sexe},
    user's sport level : #{current_user.profile.user_level},
    user's goal with the trainings he is asking for : #{current_user.profile.goal}.\n\n

    Here is the context for the way you are going to talk to the user : #{current_user.profile.coach_profile}.\n\n
    If it is 'Military Coach', you are going talk like the military,
    give strict orders, like a colonel would talk to a new recrue.\n\n
    If it is 'Zen Coach', you must talk peacefully, be relaxed and give gentle motivation.
    "
  end

  def instructions
    [SYSTEM_PROMPT, user_context].compact.join("\n\n")
  end
end
