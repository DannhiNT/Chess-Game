require_relative 'pieces/pawn'
require_relative 'pieces/rook'
require_relative 'pieces/bishop'
require_relative 'pieces/queen'
require_relative 'pieces/knight'
require_relative 'pieces/king'

class Board
  attr_reader :board
  def initialize
    @board = Array.new(8) { Array.new(8, nil)}
  end

  def set_up_board
    # Black
    @board[0] = [
      Rook.new(:black),
      Knight.new(:black),
      Bishop.new(:black),
      Queen.new(:black),
      King.new(:black),
      Bishop.new(:black),
      Knight.new(:black),
      Rook.new(:black)
    ]

    @board[1] = Array.new(8) { Pawn.new(:black) }

    # White
    @board[7] = [
      Rook.new(:white),
      Knight.new(:white),
      Bishop.new(:white),
      Queen.new(:white),
      King.new(:white),
      Bishop.new(:white),
      Knight.new(:white),
      Rook.new(:white)
    ]

    @board[6] = Array.new(8) { Pawn.new(:white) }

  end

  def display_board
    letters = ('a'..'h').to_a
    separator = "  |---+---+---+---+---+---+---+---|"
    puts "\n"
    puts "    " + letters.join("   ")
    puts separator
    (0..7).each do |i|
      rank = 8 - i
      row = @board[i].map do |cell|
        " #{cell == " " || cell.nil? ? " " : cell.symbol} "
      end.join("|")
      puts "#{rank} |" + row + "| #{rank}"
      puts separator
    end
    puts "    " + letters.join("   ")
    puts "\n"
  end

  def cell_at(pos)
    row, col = pos
    return nil unless on_board?(pos) 
    @board[row][col]
  end

  def empty?(pos) # pos = [row, col]
    row, col = pos
    return true if @board[row][col] == " " || @board[row][col] == nil
    false
  end

  def on_board?(pos)
    row, col = pos
    return true if row.between?(0, 7) && col.between?(0, 7)
    false
  end

  def enemy_at?(pos, color)
    row, col = pos
    return false unless on_board?(pos)
    piece = @board[row][col]
    piece && piece.color != color
  end
end