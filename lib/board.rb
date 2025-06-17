require_relative 'pieces/pawn'
require_relative 'pieces/rook'
require_relative 'pieces/bishop'
require_relative 'pieces/queen'
require_relative 'pieces/knight'
require_relative 'pieces/king'

class Board
  attr_reader :board, :last_move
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
    return false if row.nil? || col.nil?
    return true if row.between?(0, 7) && col.between?(0, 7)
    false
  end

  def enemy_at?(pos, color)
    row, col = pos
    return false unless on_board?(pos)
    piece = @board[row][col]
    piece && piece.color != color
  end

  def square_under_attack?(pos, color)
    (0..7).each do |row|
      (0..7).each do |col|
        piece = @board[row][col]
        next if piece.nil? || piece.color == color
        piece_valid_moves = piece.valid_move([row, col], @board, checking_check: false)
        return true if piece_valid_moves.include?(pos)
      end
    end
    false
  end

  def perform_castling(start_pos, end_pos)
    start_row, start_col = start_pos
    end_row, end_col = end_pos
    king = @board[start_row][start_col]

    if end_col == 6 # Kingside
      rook = @board[start_row][7]
      @board[end_row][end_col] = king
      @board[start_row][5] = rook
      @board[start_row][7] = nil
    elsif end_col == 2 # Queenside
      rook = @board[start_row][0]
      @board[end_row][end_col] = king
      @board[start_row][2] = rook
      @board[start_row][0] = nil
    end

    @board[start_row][start_col] = nil
    king.moved = true
    rook.moved = true
  end

  def get_promoted_pawn(color)
    puts "Pawn promotion! Choose a piece to promote to:"
    puts "Q for Queen, R for Rook, B for Bishop, K for Knight"
    choice = nil
    loop do
      print "Enter your choice: "
      input = gets.chomp.upcase
      if %w[Q R B K].include?(input)
        choice = input
        break
      else
        puts "Invalid choice. Please enter Q, R, B, or K for pawn promotion."
      end
    end

    new_piece = case choice 
    when "Q" then Queen.new(color)
    when "R" then Rook.new(color)
    when "B" then Bishop.new(color)
    when "K" then Knight.new(color)
    end
    new_piece
  end

  def move_piece(start_pos, end_pos) # [row, col]
    start_row, start_col = start_pos
    piece = @board[start_row][start_col]
    end_row, end_col = end_pos

    if piece.is_a?(King) && (start_col - end_col).abs == 2
      perform_castling(start_pos, end_pos)
      return
    end

    if piece.is_a?(Pawn) && start_col != end_col && @board[end_row][end_col].nil? # En-passant capture
      captured_row = piece.color == :white ? end_row + 1 : end_row - 1
      @board[captured_row][end_col] = nil
    end

    if piece.is_a?(Pawn)
      promotion_row = piece.color == :white ? 0 : 7
      if end_row == promotion_row
        promoted_pawn = @board.get_promoted_pawn(piece.color)
        @board[end_row][end_col] = promoted_pawn
      end
    end

    # Regular move
    @board[end_row][end_col] = piece
    @board[start_row][start_col] = nil
    piece.moved = true if piece.respond_to?(:moved)

    @last_move = { piece: piece, from: start_pos, to: end_pos }
  end

  def king_position(color)
    (0..7).each do |row|
      (0..7).each do |col|
        piece = @board[row][col]
        return [row, col] if piece.is_a?(King) && piece.color == color
      end
    end
    nil
  end

  def in_check?(color)
    king_pos = king_position(color)
    return false unless king_pos #if it is nil
    (0..7).each do |row|
      (0..7).each do |col|
        piece = @board[row][col]
        next if piece.nil? || piece.color == color 
        piece_pos = [row, col]
        valid_moves = piece.valid_move(piece_pos, self)
        return true if valid_moves.include?(king_pos)
      end
    end
    false
  end

  def duplicate_board
    duped_board = Board.new
    (0..7).each do |row|
      (0..7).each do |col|
        piece = @board[row][col]
        duped_board.board[row][col] = piece.dup
      end
    end
    duped_board
  end

  def no_legal_moves?(color)
    (0..7).each do |row|
      (0..7).each do |col|
        piece = @board[row][col]
        next if piece.nil? || piece.color != color
        piece_pos = [row, col]
        valid_moves = piece.valid_move(piece_pos, self)

        valid_moves.each do |to_pos|
          duped_board = duplicate_board
          duped_board.move_piece(piece_pos, to_pos)
          return false unless duped_board.in_check?(color)
        end
      end
    end
    true
  end

  def checkmate?(color)
    in_check?(color) && no_legal_moves?(color)
  end

  def stalemate?(color)
    !in_check?(color) && no_legal_moves?(color)
  end
end