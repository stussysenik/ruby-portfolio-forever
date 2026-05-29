namespace :content do
  desc "Create a new markdown post scaffold in content/posts"
  task :new_post, [:slug] => :environment do |_task, args|
    slug = args[:slug].to_s.strip

    abort "Usage: bin/rails content:new_post[my-new-post]" if slug.empty?

    path = Rails.root.join("content/posts/#{Date.current.iso8601}-#{slug}.md")
    abort "Post already exists: #{path}" if File.exist?(path)

    template = <<~MARKDOWN
      ---
      title: #{slug.tr("-", " ").split.map(&:capitalize).join(" ")}
      slug: #{slug}
      published_at: #{Date.current}
      excerpt: Replace this with a short summary.
      source_documents:
        - explicit user edit
      ---
      Write the note here.
    MARKDOWN

    File.write(path, template)
    puts "Created #{path}"
  end
end
