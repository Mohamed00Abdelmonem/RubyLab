require_relative 'handler'

class ConsoleHandler < Handler
  def handle(event)
    time_str = event.timestamp.strftime("%Y-%m-%d %H:%M")
    puts "\n[#{time_str}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
    puts "✓ Event logged."
  end
end
