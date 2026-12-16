require "json"

seed_file = Rails.root.join("db/seeds/library_books.json")

if seed_file.exist?
  owner = User.find_by(username: "cevherk") || User.first || User.create!(
    email: ENV.fetch("SEED_USER_EMAIL", "cevherk@example.com"),
    username: "cevherk",
    password: ENV.fetch("SEED_USER_PASSWORD", "bookshare123")
  )

  books_data = JSON.parse(File.read(seed_file))
  created_books = 0
  created_notes = 0

  books_data.each do |entry|
    title = entry["title"].to_s.strip
    author = entry["author"].to_s.strip
    next if title.blank? || author.blank?

    raw_pages = entry["pages"].to_s.strip
    page_count = raw_pages.match?(/\A\d+\z/) && raw_pages.to_i.positive? ? raw_pages.to_i : nil

    book = owner.books.find_or_initialize_by(title: title, author: author)
    if book.new_record?
      book.page_count = page_count
      book.shareable = true
      book.save!
      created_books += 1
    end

    notes = entry["notes"].to_s.strip
    if notes.present?
      comment = book.comments.find_or_initialize_by(title: "Not", content: notes, user: owner)
      if comment.new_record?
        comment.save!
        created_notes += 1
      end
    end
  end

  puts "Seeded #{created_books} new books and #{created_notes} new notes for #{owner.username} (total books: #{owner.books.count})."
end
