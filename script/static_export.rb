#!/usr/bin/env ruby
require "fileutils"
require "net/http"

BASE_URL = "http://127.0.0.1:3001"
OUTPUT_DIR = "dist"

ROUTES = %w[
  / /works /cv /process /blog /terminal /academia /likes /gifts /admin
]

SLUGS = %w[
  curate-your-own-network ipod-emulator spinning-wheel-filter
  uyr-problem infinite-checklist typewriter creative-block
  bboy-filter ph-213 dvd-corner wavelength-radio
]

POSTS = %w[
  reference-superset
  file-first-editorial
  employer-facing-content-verified-mvp
]

all_paths = ROUTES.dup
SLUGS.each { |s| all_paths << "/works/#{s}" }
POSTS.each { |s| all_paths << "/blog/#{s}" }

FileUtils.rm_rf(OUTPUT_DIR)
FileUtils.mkdir_p(OUTPUT_DIR)

all_paths.each do |path|
  uri = URI("#{BASE_URL}#{path}")
  response = Net::HTTP.get_response(uri)

  if response.is_a?(Net::HTTPSuccess)
    file_path = File.join(OUTPUT_DIR, path)
    if path.end_with?("/")
      file_path = File.join(file_path, "index.html")
    else
      file_path += ".html" unless file_path.end_with?(".html")
    end

    FileUtils.mkdir_p(File.dirname(file_path))
    File.write(file_path, response.body)
    puts "✓ #{path} -> #{file_path}"
  else
    puts "✗ #{path} -> #{response.code}"
  end
end

# Copy public assets
%w[assets previews screenshots videos icon.png icon.svg robots.txt].each do |item|
  src = "public/#{item}"
  dst = "#{OUTPUT_DIR}/#{item}"
  if File.exist?(src)
    if File.directory?(src)
      FileUtils.cp_r(src, dst)
    else
      FileUtils.cp(src, dst)
    end
    puts "✓ public/#{item}"
  end
end

puts "\nStatic export complete in #{OUTPUT_DIR}/"
