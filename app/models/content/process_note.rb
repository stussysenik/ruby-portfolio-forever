module Content
  class ProcessNote
    Step = Struct.new(:title, :kicker, :description, :artifact, keyword_init: true)

    attr_reader :title, :summary, :diagram, :steps

    def initialize(title:, summary:, diagram:, steps:)
      @title = title
      @summary = summary
      @diagram = diagram
      @steps = steps.map { |step| Step.new(**step.symbolize_keys) }
    end
  end
end
