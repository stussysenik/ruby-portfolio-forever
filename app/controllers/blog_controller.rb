class BlogController < ApplicationController
  def index
    @posts = Content::Repository.posts
  end

  def show
    @post = Content::Repository.find_post!(params[:slug])
  end
end
