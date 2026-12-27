# Command-line demo for ARA 5288 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5288"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5288.summary(lang)
puts Ara5288.privacy_note(lang)
puts
puts "== Ideas =="
Ara5288::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5288.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5288.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5288.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5288::Task.new("venue", true), Ara5288::Task.new("cake")]
guests = [Ara5288::Guest.new("Ana", 1, true), Ara5288::Guest.new("Bob", 1)]
moments = [Ara5288::Moment.new("19:00", "arrival"), Ara5288::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5288.tasks_done(tasks)}/#{tasks.size} (#{Ara5288.progress(Ara5288.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5288.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5288.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5288.budget_share(195.5, guests.size)}"
puts Ara5288.retrospective(moments, lang)
puts Ara5288.welcome("Allyson", lang)
