class SecondaryController < ApplicationController
  def terminal
    @terminal_config = Content::Repository.terminal_config
    @terminal_payload = {
      promptPath: @terminal_config.prompt_path,
      introLines: @terminal_config.intro_lines,
      whoami: @terminal_config.whoami,
      commands: @terminal_config.commands.map { |command| {name: command.name, usage: command.usage, description: command.description} },
      quickLinks: @terminal_config.quick_links.map { |link| {label: link.label, path: link.path, description: link.description} },
      neofetchFields: @terminal_config.neofetch_fields.map { |field| {label: field.label, value: field.value} }
    }
  end

  def academia
    @academia_page = Content::Repository.academia_page
    @academic_entries = Content::Repository.academic_entries
  end

  def likes
    @likes_page = Content::Repository.likes_page
    @like_groups = Content::Repository.likes
  end

  def gifts
    @gift_config = Content::Repository.gifts
  end
end
