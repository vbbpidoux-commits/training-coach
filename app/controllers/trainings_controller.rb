class TrainingsController < ApplicationController
  def index
    @trainings = current_user.trainings
  end

  def show
    @training = Training.find(training_params)
  end

  private

  def training_params
    params.require(:training).permit(:body_zone, :calories, :chat_id, :completed, :name, :time, :training_level, :training_type)
  end
end
