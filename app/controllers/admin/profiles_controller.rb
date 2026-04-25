class Admin::ProfilesController < ApplicationController
  layout "admin"
  def show
    @profile = Profile.current
  end

  def edit
    @profile = Profile.current
  end

  def update
    @profile = Profile.current
    if @profile.update(profile_params)
      redirect_to admin_profile_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def profile_params
    params.require(:profile).permit(:name, :tagline, :short_bio, :long_bio, :location, :email, :available, :edition)
  end
end
