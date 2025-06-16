require_relative 'board'
require_relative 'player'
require_relative 'piece'
require_relative 'pieces/pawn'
require_relative 'pieces/rook'
require_relative 'pieces/bishop'
require_relative 'pieces/queen'
require_relative 'pieces/knight'
require_relative 'pieces/king'
require_relative 'helpers'

class Game
  def initialize
    @board = Board.new
    @board.set_up_board
    @player1 = Player.new("White", :white)
    @player2 = Player.new("Black", :black)
    @current_player = @player1
  end

  def switch_turn
    @current_player = @current_player == @player1 ? @player2 : @player1
  end

  def get_move_input
    print "Enter your move (e.g. e2 e4): "
    move_input = gets.chomp.downcase

    #validate format
    unless move_input.match?(/^[a-h][1-8]\s[a-h][1-8]$/)
      puts "Invalid input format. Use something like 'e2 e4'."
      return [nil, nil]
    end
    from, to = move_input.split(" ") # ['e2', 'e4']
    from_pos = notation_to_index(from) # [6, 4]
    to_pos = notation_to_index(to) # [4, 4]
    [from_pos, to_pos] # [[6, 4], [4, 4]]
  end

  def valid_move?(move_from, move_to) # move_from, move_to = [[6, 4], [4, 4]]
    piece = @board.cell_at(move_from)

    if piece.nil?
      puts "No piece at #{index_to_notation(move_from)}. Try again!"
      return false
    end

    if piece.color != @current_player.color
      puts "You pick your opponent's piece. Try again!"
      return false
    end

    unless piece.valid_move(move_from, @board).include?(move_to)
      puts "Invalid move for #{piece.name} at #{index_to_notation(move_from)}. Try again!"
      return false
    end
    true
  end

  def play 
    loop do
      @board.display_board
      puts "#{@current_player.name}'s turn"
      player_move_from, player_move_to = get_move_input

      next if player_move_from.nil? || player_move_to.nil?
      next if !valid_move?(player_move_from, player_move_to)
      
      @board.move_piece(player_move_from, player_move_to)

      if @board.checkmate?(@current_player.color)
        puts "Checkmate! #{@current_player.name} wins!"
        break
      elsif @board.stalemate?(@current_player.color)
        puts "Stalemate! It's a draw."
        break
      elsif @board.in_check?(@current_player.color)
        puts "#{@current_player.name} is in check!"
      end
    switch_turn
    end
  end

end

# TODO: en-passent rule for pawn
# TODO: promotion rule for pawn
# TODO: Castling