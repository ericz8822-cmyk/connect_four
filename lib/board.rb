# frozen_string_literal: true

class Board # rubocop:disable Style/Documentation
  attr_reader :round_ended

  def initialize
    @pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _]]
    @round = 0
    @round_ended = false
  end

  def display
    @pieces.map { |row| row.join(' ') }.join("\n")
  end

  def update(player)
    move = player.get_move(@pieces)
    @pieces[4 - filled_row(move)][move - 1] = player.symbol
    @round += 1
  end

  def judge(player)
    index_col = player.move - 1
    index_row = 5 - filled_row(index_col + 1)
    if check_row(index_row, player.symbol) || check_col(index_col, player.symbol) || check_diag(player.symbol)
      @round_ended = true
      puts "Congratulations that #{player.name} won."
      return
    end

    return unless @round == 35

    @round_ended = true
    puts 'It is a draw.'
  end

  private

  def filled_row(move)
    @pieces.map { |row| row[move - 1] }.count { |row| row != '_' }
  end

  def check_row(row, symbol)
    (0..4).each do |i|
      return true if (0..3).map { |offset| @pieces[row][i + offset] }.all? { |piece| piece == symbol }
    end
    false
  end

  def check_col(col, symbol)
    (0..1).each do |i|
      return true if (0..3).map { |offset| @pieces[i + offset][col] }.all? { |piece| piece == symbol }
    end
    false
  end

  def check_diag(symbol) # rubocop:disable Metrics/AbcSize,Metrics/CyclomaticComplexity,Metrics/PerceivedComplexity
    (0..1).each do |i|
      (0..4).each do |j|
        return true if (0..3).map { |offset| @pieces[i + offset][j + offset] }.all? { |piece| piece == symbol }

        return true if (0..3).map { |offset| @pieces[4 - i - offset][j + offset] }.all? { |piece| piece == symbol }
      end
    end
    false
  end
end
