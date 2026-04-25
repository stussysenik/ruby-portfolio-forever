class Admin::DashboardController < ApplicationController
  layout "admin"
  def index
    @post_count = Post.count
    @work_count = Work.count
    @cv_entry_count = CvEntry.count
    @skill_count = Skill.count
    @published_posts = Post.published.count
    @published_works = Work.published.count
  end
end
