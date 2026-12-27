# Command-line demo for ARA 5205 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5205"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5205.summary(lang)
puts Ara5205.privacy_note(lang)
puts
puts "== Ideas =="
Ara5205::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5205.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5205.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5205.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5205::Task.new("venue", true), Ara5205::Task.new("cake")]
guests = [Ara5205::Guest.new("Ana", 1, true), Ara5205::Guest.new("Bob", 1)]
moments = [Ara5205::Moment.new("19:00", "arrival"), Ara5205::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5205.tasks_done(tasks)}/#{tasks.size} (#{Ara5205.progress(Ara5205.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5205.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5205.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5205.budget_share(195.5, guests.size)}"
puts Ara5205.retrospective(moments, lang)
puts Ara5205.welcome("Allyson", lang)
