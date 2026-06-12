require_relative 'handler'

class StatsHandler < Handler
  def initialize
    @stats = Hash.new { |hash, key| hash[key] = { count: 0, total_duration: 0 } }
    
    at_exit do
      print_summary
    end
  end

  def handle(event)
    type = event.type.upcase
    @stats[type][:count] += 1
    @stats[type][:total_duration] += event.duration.to_i
  end

  private

  def print_summary
    puts "\n=== LifeTrack Statistics Summary ==="
    if @stats.empty?
      puts "No events logged."
    else
      @stats.each do |type, data|
        puts "#{type}: #{data[:count]} sessions, #{data[:total_duration]} total minutes"
      end
    end
    puts "====================================\n"
  end
end
