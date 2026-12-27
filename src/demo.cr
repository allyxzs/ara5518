# Command-line demo for ARA 5518 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5518"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5518.summary(lang)
puts Ara5518.privacy_note(lang)
puts
puts "== Ideas =="
Ara5518::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5518.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5518.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5518.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5518::Task.new("venue", true), Ara5518::Task.new("cake")]
guests = [Ara5518::Guest.new("Ana", 1, true), Ara5518::Guest.new("Bob", 1)]
moments = [Ara5518::Moment.new("19:00", "arrival"), Ara5518::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5518.tasks_done(tasks)}/#{tasks.size} (#{Ara5518.progress(Ara5518.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5518.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5518.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5518.budget_share(195.5, guests.size)}"
puts Ara5518.retrospective(moments, lang)
puts Ara5518.welcome("Allyson", lang)
