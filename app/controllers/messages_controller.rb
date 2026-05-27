class MessagesController < ApplicationController
  def create
    @chat = Chat.find(params[:chat_id])
    @message = Message.new(message_params)
    @message.chat = @chat
    @message.role = "user"

  if @message.save
    ruby_llm_chat = RubyLLM.chat
    response = ruby_llm_chat.ask(@message.content)
    Message.create(role: "assistant", content: response.content, chat: @chat)

    redirect_to chat_path(@chat)
  else
    render "chats/show", status: :unprocessable_entity
  end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end
