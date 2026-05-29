module Content
  class Work
    attr_reader :slug, :title, :client, :year, :status, :summary, :accent, :stack,
      :outcomes, :live_url, :embed_url, :preview_image, :preview_video, :featured,
      :category, :proof_note, :kicker

    def initialize(slug:, title:, client:, year:, status:, summary:, accent:, stack:, outcomes:, live_url:, embed_url: nil, preview_image:, preview_video:, featured:, category:, proof_note:, kicker:)
      @slug = slug
      @title = title
      @client = client
      @year = year
      @status = status
      @summary = summary
      @accent = accent
      @stack = stack
      @outcomes = outcomes
      @live_url = live_url
      @embed_url = embed_url
      @preview_image = preview_image
      @preview_video = preview_video
      @featured = featured
      @category = category
      @proof_note = proof_note
      @kicker = kicker
    end

    def featured?
      @featured
    end

    def preview_video?
      @preview_video.present?
    end

    def preview_image?
      @preview_image.present?
    end

    def embed_url?
      @embed_url.present?
    end
  end
end
