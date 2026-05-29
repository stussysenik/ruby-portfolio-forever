module Content
  class ExperienceEntry
    attr_reader :period, :role, :organization, :summary, :bullets

    def initialize(period:, role:, organization:, summary:, bullets:)
      @period = period
      @role = role
      @organization = organization
      @summary = summary
      @bullets = bullets
    end
  end
end
