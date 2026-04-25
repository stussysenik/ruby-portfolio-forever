class HireController < ApplicationController
  def index
    @profile = Profile.current
    @featured_works = Work.published.featured.by_year.limit(6)
    @top_roles = CvEntry.work.limit(4)
    @skills = Skill.ordered.group_by(&:category)
  end
end
