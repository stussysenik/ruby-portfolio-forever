module ApplicationHelper
  def nav_link_class(path)
    request.path == path ? "site-nav__link site-nav__link--active" : "site-nav__link"
  end

  def page_title(title)
    title.present? ? "#{title} | #{site_content.fetch("name")}" : site_content.fetch("title")
  end

  def meta_description(description = nil)
    description.presence || site_content.fetch("description")
  end

  def markdown_to_html(markdown)
    return "".html_safe if markdown.blank?

    Kramdown::Document.new(markdown).to_html.html_safe
  end

  def absolute_url?(href)
    href.to_s.start_with?("http://", "https://", "mailto:")
  end

  def route_path_from_href(href)
    return href if href.to_s.start_with?("/")

    URI.parse(href).host.to_s.sub(/\Awww\./, "")
  rescue URI::InvalidURIError
    href
  end

  def work_preview_label(work)
    return "Video preview" if work.preview_video?
    return "Still preview" if work.preview_image?

    "Project notes"
  end

  def text_color_for_hex(hex)
    return "#111111" if hex.blank?
    normalized = hex.to_s.delete("#")
    return "#111111" unless normalized.length == 6

    r = normalized[0..1].to_i(16)
    g = normalized[2..3].to_i(16)
    b = normalized[4..5].to_i(16)
    luminance = (0.2126 * r + 0.7152 * g + 0.0722 * b) / 255.0
    luminance > 0.62 ? "#111111" : "#f7f4ee"
  end
end
