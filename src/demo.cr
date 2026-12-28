# Command-line demo for ARA 5636 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5636"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5636.summary(lang)
puts Ara5636.privacy_note(lang)
puts
puts "== Ideas =="
Ara5636::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5636.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5636.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5636.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5636::Task.new("venue", true), Ara5636::Task.new("cake")]
guests = [Ara5636::Guest.new("Ana", 1, true), Ara5636::Guest.new("Bob", 1)]
moments = [Ara5636::Moment.new("19:00", "arrival"), Ara5636::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5636.tasks_done(tasks)}/#{tasks.size} (#{Ara5636.progress(Ara5636.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5636.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5636.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5636.budget_share(195.5, guests.size)}"
puts Ara5636.retrospective(moments, lang)
puts Ara5636.welcome("Allyson", lang)
