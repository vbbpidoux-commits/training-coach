class ProfilesController < ApplicationController
  def new
    @profile = Profile.new
  end

  def create
    @profile = Profile.new(profile_params)
    if @profile.save
      redirect_to profile_path(@user), notice: "Profile was successfully created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @profile = Profile.find[params[:id]]
  end

  private

  def profile_params
    params.require(:profile).permit(:age, :coach_profile, :goal, :height, :sexe, :user_level, :weight)
  end
end
