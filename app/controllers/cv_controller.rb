class CvController < ApplicationController
  def index
    @profile = Profile.current
    @work_experience = CvEntry.work
    @education = CvEntry.education
    @awards = CvEntry.award
    @skills = Skill.ordered.group_by(&:category)
  end
end
