class HomeController < ApplicationController
  def index
    @profile = Profile.current
    @featured_works = Work.published.featured.by_year.limit(6)
    @skills = Skill.ordered.group_by(&:category)
    @posts = Post.published.order(created_at: :desc).limit(3)
  end
end
