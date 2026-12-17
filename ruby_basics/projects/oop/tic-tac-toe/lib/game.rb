require_relative "player"
require_relative "board"

class Game
  def initialize
    @board = Board.new

    @players = [
      Player.new(get_player_name(1), "X"),
      Player.new(get_player_name(2), "O")
    ]

    @current_player = @players[0]
  end

  def play
    puts "\nWelcome to Tic-Tac-Toe!"

    loop do
      @board.display

      puts "#{@current_player.name}'s turn (#{@current_player.marker})"

      position = get_player_move

      next unless @board.place_marker(position, @current_player.marker)

      if @board.winner?
        @board.display
        puts "#{@current_player.name} wins!"
        break
      end

      if @board.full?
        @board.display
        puts "It's a draw!"
        break
      end

      switch_turn
    end
  end

  private

  def get_player_name(number)
    print "Enter Player #{number}'s name: "
    gets.chomp
  end

  def get_player_move
    loop do
      print "Choose a position (1-9): "
      input = gets.chomp

      unless input.match?(/\A[1-9]\z/)
        puts "Invalid input. Enter a number between 1 and 9."
        next
      end

      position = input.to_i - 1

      return position if @board.valid_move?(position)

      puts "That position is already occupied."
    end
  end

  def switch_turn
    @current_player = if @current_player == @players[0]
                        @players[1]
                      else
                        @players[0]
                      end
  end
end