# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or alongside the database with db:setup).

# Profile
profile = Profile.find_or_initialize_by(name: "Stüssy Senik")
profile.assign_attributes(
  tagline: "Design Engineer · Creative Producer",
  short_bio: "Building at the intersection of engineering, creative production, and design — from code to camera",
  long_bio: "I'm a formally trained Software Engineer turned Artist & self-taught Designer with over 8 years of experience crafting delight through impactful interfaces, experiences & artifacts.\n\nMy practice focuses on the application of computational techniques as a tool to augment the design & art direction process. I'm a creator at heart & I'm deeply passionate about:\n\na) Building platforms & systems that enable creation, encourage tinkering while empowering businesses and individual creators\n\nb) Designing novel, effective interactive experiences that challenge the status quo",
  location: "NYC / PRAGUE",
  email: "itsmxzou@gmail.com",
  available: true,
  edition: "01"
)
profile.save!

# Skills
skills_data = [
  # Design
  { name: "Motion Design", category: "design", proficiency: 0.85, years_used: 6 },
  { name: "UX & Product Design", category: "design", proficiency: 0.75, years_used: 5 },
  { name: "Visual Design", category: "design", proficiency: 0.9, years_used: 8 },
  { name: "Sound Design", category: "design", proficiency: 0.7, years_used: 4 },
  { name: "3D & CGI", category: "design", proficiency: 0.8, years_used: 5 },
  # Technology
  { name: "Unreal Engine", category: "technology", proficiency: 0.75, years_used: 3 },
  { name: "Rhino & Grasshopper", category: "technology", proficiency: 0.7, years_used: 4 },
  { name: "WebGPU & WASM", category: "technology", proficiency: 0.8, years_used: 3 },
  { name: "Three.js & WebGL", category: "technology", proficiency: 0.85, years_used: 5 },
  { name: "Hardware & Sensors", category: "technology", proficiency: 0.65, years_used: 3 },
  { name: "Creative Coding", category: "technology", proficiency: 0.9, years_used: 8 },
  # Art
  { name: "Art Direction", category: "art", proficiency: 0.85, years_used: 6 },
  { name: "Filmmaking", category: "art", proficiency: 0.8, years_used: 5 },
  { name: "Lighting Design", category: "art", proficiency: 0.75, years_used: 4 },
  { name: "Digital Fabrication", category: "art", proficiency: 0.6, years_used: 2 },
  { name: "Illustration", category: "art", proficiency: 0.7, years_used: 6 }
]

skills_data.each do |skill_attrs|
  Skill.find_or_create_by!(name: skill_attrs[:name]) do |s|
    s.assign_attributes(skill_attrs)
  end
end

# CV Entries - Work Experience
work_entries = [
  {
    entry_type: "work",
    title: "AI/ML Growth Product Design Engineer",
    organization: "Attendu",
    location: "Prague, Czechia",
    start_date: "2026-02",
    end_date: "present",
    description: "Shipping production-ready B2B features for high-trust coding scenarios; contributed to product reaching #1 Product of the Day on Product Hunt (Sep 2025)",
    highlights: "Rapid-building production-ready software for B2B high-trust, risk, safety and resilience coding scenarios\nT-shaped development spanning QA assurance and product ownership\nSetting leadership in the Czech market for parallel agent development and DevOps",
    tools: "TypeScript, SvelteKit, AI/ML, DevOps",
    sort_order: 1
  },
  {
    entry_type: "work",
    title: "Growth Hacker",
    organization: "@WAVELENGTH RADIO",
    location: "New York, United States",
    start_date: "2024-09",
    end_date: "present",
    description: "Founded and grew a global radio community platform inspired by Virgil Abloh's legacy, producing pocket-sized audio experiences",
    highlights: "Built wavelengthradio.media — a global site for radio community listeners\nProduced 'digital Letters' — a series of pocket-sized audio experiences tunneling past, present, and future",
    url: "https://www.wavelengthradio.media",
    sort_order: 2
  },
  {
    entry_type: "work",
    title: "Business Development Translator",
    organization: "Dahua Technology",
    location: "Budapest, Hungary",
    start_date: "2025-10",
    end_date: "2026-02",
    description: "Managed bilingual communication (Chinese to Czech) for 100+ attendees at a B2B event covering AI/ML camera monitoring and chip technology advancements",
    highlights: "Facilitated smooth cross-cultural communication for B2B camera monitoring systems and AI/ML technology presentations",
    sort_order: 3
  },
  {
    entry_type: "work",
    title: "Simultaneous Translator",
    organization: "RIWAY International",
    location: "Singapore",
    start_date: "2021-01",
    end_date: "2022-03",
    description: "Simultaneously translated multi-day conference events (500+ attendees) across English, Chinese, and Czech — covering medical, business, and negotiation topics",
    highlights: "Translated several multi-day conferences with 500+ attendees across EN/ZH/CZ\nCovered medical health, business sales, and negotiation subject matter",
    sort_order: 4
  },
  {
    entry_type: "work",
    title: "Project Program Coordinator",
    organization: "Flip Makers",
    location: "Remote",
    start_date: "2020-03",
    end_date: "2021-03",
    description: "Led a remote global team of designers and developers in response to COVID-19, polishing and redesigning NGO brand identities to support the global economy",
    highlights: "Coordinated a global remote team of designers/developers during COVID-19\nRedesigned multiple NGO brand identities to support economic recovery",
    sort_order: 5
  },
  {
    entry_type: "work",
    title: "Junior Frontend Software Engineer",
    organization: "Attendu",
    location: "Prague, Czechia",
    start_date: "2019-05",
    end_date: "2019-08",
    description: "Built responsive event platforms for IKEA and Vodafone using Vue.js, serving internal team-building programmes",
    highlights: "Worked with clients like IKEA and Vodafone on custom event website solutions\nDelivered responsive web design, Vue.js development, REST API integration, and content management",
    tools: "Vue.js, REST API, Postman, CSS",
    sort_order: 6
  },
  {
    entry_type: "work",
    title: "Steadicam Operator & Location Scout",
    organization: "IMAGE.IN / EU-funded (OPU)",
    location: "Prague, Czechia",
    start_date: "2018-12",
    end_date: "2019-05",
    description: "Contributed to a UNICEF-funded humanitarian filmmaking project teaching audio-visual skills to children from migrant backgrounds in Czechia",
    highlights: "Taught beginner filmmaking skills to children from migrant backgrounds\nOperated steadicam and scouted locations for EU-funded productions",
    sort_order: 7
  }
]

work_entries.each do |entry_attrs|
  CvEntry.find_or_create_by!(title: entry_attrs[:title], entry_type: "work") do |e|
    e.assign_attributes(entry_attrs)
  end
end

# CV Entries - Education
education_entries = [
  {
    entry_type: "education",
    title: "Engineering Technology",
    organization: "The Cooper Union for the Advancement of Science and Art",
    location: "New York, NY",
    start_date: "2022-09",
    end_date: "2025-05",
    description: "Dropped out junior year to self-learn advanced computer science topics — deep learning, computer vision, and systems engineering",
    sort_order: 1
  },
  {
    entry_type: "education",
    title: "AAS, Film Production & Creative Management",
    organization: "Academy of Performing Arts in Prague (FAMU)",
    location: "Prague, Czechia",
    start_date: "2021-07",
    end_date: "2022-07",
    description: "Film production and creative management at one of the oldest film schools in Europe",
    sort_order: 2
  },
  {
    entry_type: "education",
    title: "High School Diploma, Liberal Arts",
    organization: "Northfield Mount Hermon",
    location: "Gill, MA",
    start_date: "2019-08",
    end_date: "2021-05",
    sort_order: 3
  },
  {
    entry_type: "education",
    title: "High School Diploma, Liberal Arts",
    organization: "Gymnázium Altis",
    location: "Prague, Czechia",
    start_date: "2015-09",
    end_date: "2019-06",
    sort_order: 4
  }
]

education_entries.each do |entry_attrs|
  CvEntry.find_or_create_by!(title: entry_attrs[:title], entry_type: "education") do |e|
    e.assign_attributes(entry_attrs)
  end
end

# CV Entries - Awards
award_entries = [
  {
    entry_type: "award",
    title: "#1 Product of the Day",
    organization: "Product Hunt",
    start_date: "2025-09",
    description: "Attendu — recognized as the top product launch of the day",
    sort_order: 1
  }
]

award_entries.each do |entry_attrs|
  CvEntry.find_or_create_by!(title: entry_attrs[:title], entry_type: "award") do |e|
    e.assign_attributes(entry_attrs)
  end
end

# Works
works_data = [
  {
    title: "mymind.com clone",
    year: 2026,
    month: 1,
    category: "personal software",
    link: "https://curate-your-own-network.stussysenik.com",
    featured: "orange",
    tools: "JavaScript, WebGL",
    published: true
  },
  {
    title: "iPod emulator",
    year: 2026,
    month: 1,
    category: "tool",
    link: "https://ipod-music.vercel.app",
    featured: "cloud",
    tools: "JavaScript, WebGL, ARKit",
    published: true
  },
  {
    title: "spinning wheel AR face filter lottery",
    year: 2026,
    month: 1,
    category: "tool",
    link: "https://spinning-wheel-filter.vercel.app",
    featured: "ocean",
    tools: "JavaScript, WebGL, ARKit",
    published: true
  },
  {
    title: "uyr-problem",
    year: 2025,
    month: 12,
    category: "tool",
    link: "https://uyr-problem.vercel.app",
    featured: "cloud",
    tools: "JavaScript, WebGL",
    published: true
  },
  {
    title: "infinite checklist",
    year: 2025,
    month: 12,
    category: "tool",
    link: "https://infinite-checklist.vercel.app",
    published: true
  },
  {
    title: "typewriter that doesn't delete, or can't go back",
    year: 2025,
    month: 12,
    category: "tool",
    link: "https://clean-writer.vercel.app",
    featured: "gold",
    published: true
  },
  {
    title: "ARE YOU HAVING A CREATIVE BLOCK?",
    year: 2025,
    month: 12,
    category: "art",
    link: "https://creative-block.vercel.app",
    featured: "ocean",
    published: true
  },
  {
    title: "AR b-boy filter",
    year: 2025,
    month: 12,
    category: "AR/XR",
    link: "https://bboy-filter.vercel.app",
    featured: "pink",
    published: true
  },
  {
    title: "PH-213 - Electricity, Current and Magnetism concepts viz",
    year: 2024,
    month: 11,
    category: "science",
    link: "https://ph213.vercel.app",
    featured: "electric-green",
    published: true
  },
  {
    title: "DVD corner video animation",
    year: 2025,
    month: 2,
    category: "art",
    link: "https://dvd-video-animation.vercel.app",
    tools: "Three.js, WebGL",
    published: true
  },
  {
    title: "@WAVELENGTH RADIO",
    year: 2024,
    month: 10,
    category: "music DJ",
    link: "https://wavelength-radio.vercel.app",
    featured: "cloud",
    published: true
  }
]

works_data.each do |work_attrs|
  Work.find_or_create_by!(title: work_attrs[:title]) do |w|
    w.assign_attributes(work_attrs)
  end
end

# Blog Post
post = Post.find_or_initialize_by(title: "Hello World")
post.body = "This is the first post on the minimal portfolio."
post.published = true
post.save!

puts "Seeded #{Profile.count} profile, #{Skill.count} skills, #{CvEntry.count} CV entries, #{Work.count} works, #{Post.count} posts"
