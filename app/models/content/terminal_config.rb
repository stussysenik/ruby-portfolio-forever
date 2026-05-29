module Content
  class TerminalConfig
    Command = Struct.new(:name, :usage, :description, keyword_init: true)
    QuickLink = Struct.new(:label, :path, :description, keyword_init: true)
    Field = Struct.new(:label, :value, keyword_init: true)

    attr_reader :title, :summary, :prompt_path, :ascii_logo, :intro_lines, :whoami, :commands, :quick_links, :neofetch_fields

    def initialize(title:, summary:, prompt_path:, ascii_logo:, intro_lines:, whoami:, commands:, quick_links:, neofetch_fields:)
      @title = title
      @summary = summary
      @prompt_path = prompt_path
      @ascii_logo = ascii_logo
      @intro_lines = intro_lines
      @whoami = whoami
      @commands = commands.map { |command| Command.new(**command.symbolize_keys) }
      @quick_links = quick_links.map { |link| QuickLink.new(**link.symbolize_keys) }
      @neofetch_fields = neofetch_fields.map { |field| Field.new(**field.symbolize_keys) }
    end
  end
end
