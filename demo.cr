# Command-line demo for ARA 5513 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5513"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5513.summary(lang)
puts Ara5513.privacy_note(lang)
puts
puts "== Ideas =="
Ara5513::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5513.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5513.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5513.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5513::Task.new("venue", true), Ara5513::Task.new("cake")]
guests = [Ara5513::Guest.new("Ana", 1, true), Ara5513::Guest.new("Bob", 1)]
moments = [Ara5513::Moment.new("19:00", "arrival"), Ara5513::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5513.tasks_done(tasks)}/#{tasks.size} (#{Ara5513.progress(Ara5513.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5513.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5513.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5513.budget_share(195.5, guests.size)}"
puts Ara5513.retrospective(moments, lang)
puts Ara5513.welcome("Allyson", lang)
