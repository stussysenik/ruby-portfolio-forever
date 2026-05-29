module Content
  class GiftConfig
    attr_reader :title, :manifesto, :description, :email, :suggestions

    def initialize(title:, manifesto:, description:, email:, suggestions:)
      @title = title
      @manifesto = manifesto
      @description = description
      @email = email
      @suggestions = suggestions
    end
  end
end
