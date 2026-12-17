class Board  
  WINNING_COMBINATIONS = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6]
  ]

  def initialize
    @cells = Array.new(9, " ")
  end
 
  def display
    puts
    puts " #{@cells[0]} | #{@cells[1]} | #{@cells[2]} "
    puts "---+---+---"
    puts " #{@cells[3]} | #{@cells[4]} | #{@cells[5]} "
    puts "---+---+---"
    puts " #{@cells[6]} | #{@cells[7]} | #{@cells[8]} "
    puts
  end

  def place_marker(position, marker)
    return false unless valid_move?(position)

    @cells[position] = marker
    true
  end

  def valid_move?(position)
    position.between?(0, 8) && @cells[position] == " "
  end

  def winner?
    WINNING_COMBINATIONS.any? do |combination|
      first, second, third = combination

      @cells[first]  != " " &&
      @cells[first]  == @cells[second] &&
      @cells[second] == @cells[third]
    end
  end

  def full?
    @cells.none?(" ")
  end
end