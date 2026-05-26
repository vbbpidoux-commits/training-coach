class ProfilesController < ApplicationController
  def new
    @profile = Profile.new
  end

  def create
    @profile = Profile.new(profile_params)
    @profile.user = current_user
    if @profile.save
      redirect_to profile_path(@profile), notice: "Profile was successfully created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @profile = Profile.find(params[:id])
  end

  def edit
    @profile = Profile.find(params[:id])
  end

  def update
    @profile = Profile.find(params[:id])
    if @profile.update(profile_params)
      redirect_to profile_path(@profile), notice: "Profile was successfully updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # --------------- DEFINITIONS PRIVEES --------------
  private

  def profile_params
    params.require(:profile).permit(:age, :coach_profile, :goal, :height, :sexe, :user_level, :weight)
  end

  def set_profile
    @profile = Profile.find(params[:id])
  end
end
