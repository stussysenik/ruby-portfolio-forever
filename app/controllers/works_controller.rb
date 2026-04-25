class WorksController < ApplicationController
  def index
    @works = Work.published.by_year
  end

  def show
    @work = Work.published.find(params[:id])
  end
end
