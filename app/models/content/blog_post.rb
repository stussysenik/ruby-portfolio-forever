module Content
  class BlogPost
    attr_reader :title, :slug, :published_at, :excerpt, :body, :source_documents, :source_path

    def initialize(title:, slug:, published_at:, excerpt:, body:, source_documents:, source_path:)
      @title = title
      @slug = slug
      @published_at = published_at
      @excerpt = excerpt
      @body = body
      @source_documents = source_documents
      @source_path = source_path
    end
  end
end
