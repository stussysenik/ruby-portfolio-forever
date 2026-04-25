class Admin::CvEntriesController < ApplicationController
  layout "admin"
  before_action :set_cv_entry, only: %i[edit update destroy]

  def index
    @cv_entries = CvEntry.order(entry_type: :asc, sort_order: :asc)
  end

  def new
    @cv_entry = CvEntry.new
  end

  def create
    @cv_entry = CvEntry.new(cv_entry_params)
    if @cv_entry.save
      redirect_to admin_cv_entries_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @cv_entry.update(cv_entry_params)
      redirect_to admin_cv_entries_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @cv_entry.destroy
    redirect_to admin_cv_entries_path
  end

  private

  def set_cv_entry
    @cv_entry = CvEntry.find(params[:id])
  end

  def cv_entry_params
    params.require(:cv_entry).permit(:entry_type, :title, :organization, :location, :start_date, :end_date, :description, :highlights, :tools, :collaborators, :url, :sort_order)
  end
end
