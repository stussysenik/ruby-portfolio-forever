class Admin::WorksController < ApplicationController
  layout "admin"
  before_action :set_work, only: %i[edit update destroy]

  def index
    @works = Work.order(year: :desc, created_at: :desc)
  end

  def new
    @work = Work.new
  end

  def create
    @work = Work.new(work_params)
    if @work.save
      redirect_to admin_works_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @work.update(work_params)
      redirect_to admin_works_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @work.destroy
    redirect_to admin_works_path
  end

  private

  def set_work
    @work = Work.find(params[:id])
  end

  def work_params
    params.require(:work).permit(:title, :year, :month, :category, :description, :link, :featured, :tools, :published)
  end
end
