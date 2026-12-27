# Command-line demo for ARA 5395 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5395"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5395.summary(lang)
puts Ara5395.privacy_note(lang)
puts
puts "== Ideas =="
Ara5395::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5395.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5395.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5395.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5395::Task.new("venue", true), Ara5395::Task.new("cake")]
guests = [Ara5395::Guest.new("Ana", 1, true), Ara5395::Guest.new("Bob", 1)]
moments = [Ara5395::Moment.new("19:00", "arrival"), Ara5395::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5395.tasks_done(tasks)}/#{tasks.size} (#{Ara5395.progress(Ara5395.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5395.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5395.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5395.budget_share(195.5, guests.size)}"
puts Ara5395.retrospective(moments, lang)
puts Ara5395.welcome("Allyson", lang)
