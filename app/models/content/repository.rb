require "yaml"

module Content
  class Repository
    class << self
      def site
        load_yaml("site.yml")
      end

      def profile
        Profile.new(**load_yaml("profile.yml").symbolize_keys.except(:experience))
      end

      def works
        load_yaml("works.yml").fetch("works").map do |work|
          Work.new(**work.symbolize_keys)
        end
      end

      def featured_works
        works.select(&:featured?)
      end

      def featured_work_excerpt
        first_work = load_yaml("works.yml").fetch("works").first.slice("slug", "title", "year", "summary", "preview_video")
        YAML.dump(first_work)
      end

      def experience_entries
        load_yaml("profile.yml").fetch("experience").map do |entry|
          ExperienceEntry.new(**entry.symbolize_keys)
        end
      end

      def process_note
        ProcessNote.new(**load_yaml("process.yml").symbolize_keys)
      end

      def terminal_config
        TerminalConfig.new(**load_yaml("terminal.yml").symbolize_keys)
      end

      def academia_page
        load_yaml("academia.yml")
      end

      def academic_entries
        academia_page.fetch("entries").map do |entry|
          AcademicEntry.new(**entry.symbolize_keys)
        end
      end

      def likes
        load_yaml("likes.yml").fetch("groups").map do |group|
          LikeGroup.new(**group.symbolize_keys)
        end.sort_by(&:order)
      end

      def likes_page
        load_yaml("likes.yml")
      end

      def gifts
        GiftConfig.new(**load_yaml("gifts.yml").symbolize_keys)
      end

      def posts
        Dir.glob(posts_root.join("*.md")).sort.reverse.map { |path| load_post(path) }
      end

      def provenance
        load_yaml("provenance.yml")
      end

      def find_work!(slug)
        works.find { |work| work.slug == slug } || raise(ActionController::RoutingError, "Not Found")
      end

      def find_post!(slug)
        posts.find { |post| post.slug == slug } || raise(ActionController::RoutingError, "Not Found")
      end

      private

      def content_root
        Rails.root.join("config/content")
      end

      def posts_root
        Rails.root.join("content/posts")
      end

      def load_yaml(file_name)
        YAML.safe_load_file(content_root.join(file_name), permitted_classes: [Date, Time], aliases: true)
      end

      def load_post(path)
        raw = File.read(path)
        match = raw.match(/\A---\s*\n(?<frontmatter>.*?)\n---\s*\n(?<body>.*)\z/m)
        raise ArgumentError, "Post is missing front matter: #{path}" unless match

        frontmatter = YAML.safe_load(match[:frontmatter], permitted_classes: [Date, Time], aliases: true).symbolize_keys

        BlogPost.new(
          title: frontmatter.fetch(:title),
          slug: frontmatter.fetch(:slug),
          published_at: frontmatter.fetch(:published_at).to_date,
          excerpt: frontmatter.fetch(:excerpt),
          body: match[:body].strip,
          source_documents: Array(frontmatter[:source_documents]),
          source_path: path.sub("#{Rails.root}/", "")
        )
      end
    end
  end
end
