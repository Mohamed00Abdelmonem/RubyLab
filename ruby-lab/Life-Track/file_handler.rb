require_relative 'handler'

class FileHandler < Handler
  def initialize(file_path = 'lifetrack.log')
    @file_path = file_path
  end

  def handle(event)
    time_str = event.timestamp.strftime("%Y-%m-%d %H:%M")
    File.open(@file_path, 'a') do |f|
      f.puts "[#{time_str}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
    end
  end
end
