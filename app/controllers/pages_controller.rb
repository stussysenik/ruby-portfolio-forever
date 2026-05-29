class PagesController < ApplicationController
  def home
    @featured_works = Content::Repository.featured_works
    @all_works = Content::Repository.works
    @source_excerpt = Content::Repository.featured_work_excerpt
  end

  def cv
    @experience_entries = Content::Repository.experience_entries
  end

  def workflow
    @process_note = Content::Repository.process_note
    render :process
  end
end
