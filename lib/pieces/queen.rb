require_relative '../piece'

class Queen < Piece
  attr_accessor :name, :color, :symbol
  def initialize(color)
    super("queen", color, color == :white ? "♕" : "♛")
  end

  def valid_move(pos, board, checking_check: true)
  row, col = pos
  valid_moves = []

  directions = [
    [1, 0],   # down
    [-1, 0],  # up
    [0, 1],   # right
    [0, -1],  # left
    [1, 1],   # up-right
    [-1, -1], # down-left
    [1, -1],  # down-left
    [-1, 1]   # down-right
  ]

  directions.each do |row_change, col_change|
    1.upto(7) do |i|
      new_row = row + i * row_change
      new_col = col + i * col_change
      new_pos = [new_row, new_col]

      break unless board.on_board?(new_pos)

      if board.empty?(new_pos)
        valid_moves << new_pos
      elsif board.enemy_at?(new_pos, color)
        valid_moves << new_pos
        break  # capture, then stop in that direction
      else
        break  # break if blocked by ally
      end
    end
  end
  valid_moves
  end
end