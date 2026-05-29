class AdminController < ApplicationController
  def show
    @posts = Content::Repository.posts
    @provenance = Content::Repository.provenance
    @works = Content::Repository.works
    @preview_routes = [
      { label: "Home", path: "/" },
      { label: "Works", path: "/works" },
      { label: "CV", path: "/cv" },
      { label: "Process", path: "/process" },
      { label: "Blog", path: "/blog" }
    ]
  end
end
