require_relative 'event'
require_relative 'event_router'
require_relative 'console_handler'
require_relative 'file_handler'
require_relative 'stats_handler'

def print_menu
  puts "\n=== LifeTrack ==="
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"
  print "\nChoose an option: "
end

def main
  router = EventRouter.new
  router.register(ConsoleHandler.new)
  router.register(FileHandler.new)
  router.register(StatsHandler.new)

  loop do
    print_menu
    choice = gets&.chomp

    type = case choice
           when "1" then "WORK"
           when "2" then "STUDY"
           when "3" then "EXERCISE"
           when "4" then "MEAL"
           when "5"
             exit(0)
           else
             puts "Invalid option."
             next
           end

    print "Description: "
    description = gets&.chomp

    print "Duration (minutes): "
    duration = gets&.chomp

    event = Event.new(
      type: type,
      description: description,
      duration: duration
    )

    router.dispatch(event)
  end
end

main if __FILE__ == $PROGRAM_NAME
