# Command-line demo for ARA 4358 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4358"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4358.summary(lang)
puts Ara4358.privacy_note(lang)
puts
puts "== Ideas =="
Ara4358::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4358.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4358.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4358.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4358::Task.new("venue", true), Ara4358::Task.new("cake")]
guests = [Ara4358::Guest.new("Ana", 1, true), Ara4358::Guest.new("Bob", 1)]
moments = [Ara4358::Moment.new("19:00", "arrival"), Ara4358::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4358.tasks_done(tasks)}/#{tasks.size} (#{Ara4358.progress(Ara4358.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4358.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4358.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4358.budget_share(195.5, guests.size)}"
puts Ara4358.retrospective(moments, lang)
puts Ara4358.welcome("Allyson", lang)
