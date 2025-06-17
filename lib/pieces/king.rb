require_relative '../piece'

class King < Piece
  attr_accessor :name, :color, :symbol, :moved
  def initialize(color)
    super("king", color, color == :white ? "♔" : "♚")
    @moved = false
  end
  

  def valid_move(pos, board, checking_check: true) # calculate all possible moves a pawn can make from a given position
    row, col = pos
    valid_moves = []
    directions = [
      [1, 0],   # up
      [-1, 0],  # down
      [0, 1],   # right
      [0, -1],  # left
      [1, 1],   # up-right
      [-1, 1],  # down-right
      [1, -1],  # up-left
      [-1, -1]  # down-left
  ]
  directions.each do |row_change, col_change|
    new_row = row + row_change
    new_col = col + col_change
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

  unless checking_check
    if !self.moved && !board.in_check?(self.color)
      # Kingside castling
      kingside_rook = board.cell_at([row, 7])
      if kingside_rook.is_a?(Rook) && !kingside_rook.moved
        path_clear = (col+1..col+2).all? { |c| board.empty?([row, c]) }
        safe_to_castle = [col+1, col+2].all? { |c| !board.square_under_attack?([row, c], color) }

        if path_clear && safe_to_castle
          valid_moves << [row, col + 2]
        end
      end

      # Queenside castling
      queenside_rook = board.cell_at([row, 0])
      if queenside_rook.is_a?(Rook) && !queenside_rook.moved
        path_clear = (col-3..col-1).all? { |c| board.empty?([row, c]) }
        safe_to_castle = [col-1, col-2, col-3].all? { |c| !board.square_under_attack?([row, c], color) }

        if path_clear && safe_to_castle
          valid_moves << [row, col - 2]
        end
      end
    end
  end
  valid_moves
  end
end