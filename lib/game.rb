# frozen_string_literal: true

require_relative 'board'
require_relative 'player'

class Game # rubocop:disable Style/Documentation
  def initialize
    @board = Board.new
    @player1 = Player.new('player1', 'x')
    @player2 = Player.new('player2', 'o')
  end

  def play
    puts @board.display
    until @board.round_ended
      @board.update(@player1)
      puts @board.display
      @board.judge(@player1)
      break if @board.round_ended

      @board.update(@player2)
      puts @board.display
      @board.judge(@player2)
    end
  end
end
