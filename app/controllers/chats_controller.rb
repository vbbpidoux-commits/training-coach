class ChatsController < ApplicationController
  def create
    @chat = Chat.new(title: "🤖 New chat")
    @chat.user = current_user

    if @chat.save
      redirect_to chat_path(@chat)
    else
      render "trainings/index", status: :unprocessable_entity
    end
  end

  def show
    @chat = Chat.find(params[:id])
    @message = Message.new
  end
end
