class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :load_shell_content
  helper_method :site_content, :profile, :nav_items, :connections, :secondary_routes

  private

  def load_shell_content
    @site_content = Content::Repository.site
    @profile = Content::Repository.profile
  end

  def site_content
    @site_content
  end

  def profile
    @profile
  end

  def nav_items
    @site_content.fetch("nav")
  end

  def connections
    @profile.links
  end

  def secondary_routes
    @site_content.fetch("secondary_routes", [])
  end
end
