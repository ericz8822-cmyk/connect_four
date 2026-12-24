# frozen_string_literal: true

class Player # rubocop:disable Style/Documentation
  attr_reader :symbol, :move, :name

  def initialize(name, symbol)
    @name = name
    @symbol = symbol
    @move = nil
  end

  def get_move(pieces)
    puts 'Please enter the column where you want to put your pieces.'
    move = gets.chomp.to_i
    move = gets.chomp.to_i until check_move(move, pieces)
    @move = move
    @move
  end

  private

  def check_move(move, pieces)
    return true if [*1..7].include?(move) && piece_on_column(move, pieces) != 5

    puts 'Please enter a valid move'
  end

  def piece_on_column(col, pieces)
    pieces.count { |row| row[col - 1] != '_' }
  end
end
