class PagesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_page, only: [:show, :destroy]

  def index
    @pages = current_user.pages.order(created_at: :desc)
  end

  def new
    @page = Page.new
  end

  def create
    @page = current_user.pages.build(page_params)
    if @page.save
      redirect_to page_path(@page), notice: "Session créée !"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @messages = @page.messages.order(:created_at)
    @new_message = Message.new
  end

  def destroy
    @page.destroy
    redirect_to pages_path, notice: "Session supprimée."
  end

  private

  def set_page
    @page = current_user.pages.find(params[:id])
  end

  def page_params
    params.require(:page).permit(:title)
  end
end
