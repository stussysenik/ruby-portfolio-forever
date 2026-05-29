module Content
  class AcademicEntry
    attr_reader :title, :authors, :venue, :year, :description, :paper_url, :code_url, :demo_url

    def initialize(title:, authors:, venue:, year:, description:, paper_url:, code_url:, demo_url:)
      @title = title
      @authors = authors
      @venue = venue
      @year = year
      @description = description
      @paper_url = paper_url
      @code_url = code_url
      @demo_url = demo_url
    end

    def links
      [
        ["Paper", paper_url],
        ["Code", code_url],
        ["Demo", demo_url]
      ].select { |_, href| href.present? }
    end
  end
end
