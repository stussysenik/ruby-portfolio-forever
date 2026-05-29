class WorksController < ApplicationController
  def index
    @works = Content::Repository.works
    @showcase_works = @works.select { |work| work.embed_url? || work.preview_video? || work.preview_image? }
  end

  def show
    @work = Content::Repository.find_work!(params[:slug])
  end
end
