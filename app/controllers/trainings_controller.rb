class TrainingsController < ApplicationController
  def index
    @trainings = Training.all
  end

  def show
    @training = Trainings.find(training_params)
  end

  private

  def training_params
    params.require(:training).permit(:body_zone, :calories, :chat_id, :completed, :name, :time, :training_level, :training_type)
  end
end
