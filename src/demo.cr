# Command-line demo for ARA 4127 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4127"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4127.summary(lang)
puts Ara4127.privacy_note(lang)
puts
puts "== Ideas =="
Ara4127::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4127.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4127.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4127.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4127::Task.new("venue", true), Ara4127::Task.new("cake")]
guests = [Ara4127::Guest.new("Ana", 1, true), Ara4127::Guest.new("Bob", 1)]
moments = [Ara4127::Moment.new("19:00", "arrival"), Ara4127::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4127.tasks_done(tasks)}/#{tasks.size} (#{Ara4127.progress(Ara4127.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4127.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4127.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4127.budget_share(195.5, guests.size)}"
puts Ara4127.retrospective(moments, lang)
puts Ara4127.welcome("Allyson", lang)
