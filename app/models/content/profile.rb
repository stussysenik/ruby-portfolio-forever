module Content
  class Profile
    Link = Struct.new(:label, :href, keyword_init: true)

    attr_reader :name, :legal_name, :role, :location, :status, :email, :website,
      :summary, :hero_summary, :disciplines, :links

    def initialize(name:, legal_name:, role:, location:, status:, email:, website:, summary:, hero_summary:, disciplines:, links:)
      @name = name
      @legal_name = legal_name
      @role = role
      @location = location
      @status = status
      @email = email
      @website = website
      @summary = summary
      @hero_summary = hero_summary
      @disciplines = disciplines
      @links = links.map { |link| Link.new(**link.symbolize_keys) }
    end
  end
end
