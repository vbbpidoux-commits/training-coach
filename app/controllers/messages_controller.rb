class MessagesController < ApplicationController
  before_action :authenticate_user!

  def create
    @page = current_user.pages.find(params[:page_id])
    @page.with_instructions(@page.system_prompt)
         .ask(params[:message][:content], model: "gpt-4o-mini")
    redirect_to page_path(@page)
  end
end
