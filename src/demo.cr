# Command-line demo for ARA 4449 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4449"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4449.summary(lang)
puts Ara4449.privacy_note(lang)
puts
puts "== Ideas =="
Ara4449::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4449.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4449.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4449.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4449::Task.new("venue", true), Ara4449::Task.new("cake")]
guests = [Ara4449::Guest.new("Ana", 1, true), Ara4449::Guest.new("Bob", 1)]
moments = [Ara4449::Moment.new("19:00", "arrival"), Ara4449::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4449.tasks_done(tasks)}/#{tasks.size} (#{Ara4449.progress(Ara4449.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4449.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4449.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4449.budget_share(195.5, guests.size)}"
puts Ara4449.retrospective(moments, lang)
puts Ara4449.welcome("Allyson", lang)
