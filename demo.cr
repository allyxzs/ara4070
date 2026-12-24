# Command-line demo for ARA 4070 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4070"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4070.summary(lang)
puts Ara4070.privacy_note(lang)
puts
puts "== Ideas =="
Ara4070::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4070.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4070.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4070.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4070::Task.new("venue", true), Ara4070::Task.new("cake")]
guests = [Ara4070::Guest.new("Ana", 1, true), Ara4070::Guest.new("Bob", 1)]
moments = [Ara4070::Moment.new("19:00", "arrival"), Ara4070::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4070.tasks_done(tasks)}/#{tasks.size} (#{Ara4070.progress(Ara4070.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4070.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4070.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4070.budget_share(195.5, guests.size)}"
puts Ara4070.retrospective(moments, lang)
puts Ara4070.welcome("Allyson", lang)
