# frozen_string_literal: true

require_relative '../lib/player'

describe Player do # rubocop:disable Metrics/BlockLength
  subject(:player) { described_class.new('Player', 'x') }
  describe '#get_move' do # rubocop:disable Metrics/BlockLength
    context 'when receives two invalid moves' do
      before(:each) do
        allow(player).to receive(:gets).and_return("a\n", "8\n", "4\n")
      end
      it 'shows prompt once and caution two times' do
        prompt = 'Please enter the column where you want to put your pieces.'
        caution = 'Please enter a valid move'
        expect(player).to receive(:puts).with(prompt).once
        expect(player).to receive(:puts).with(caution).twice
        pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _]]
        player.get_move(pieces)
      end
      it 'returns correct' do
        pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _]]
        expect(player.get_move(pieces)).to eq(4)
      end
      it 'update move' do
        pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _]]
        player.get_move(pieces)
        expect(player.instance_variable_get(:@move)).to eq(4)
      end
    end
    context 'when receives a move in a full column and then two invalid move' do
      before(:each) do
        allow(player).to receive(:gets).and_return("4\n", "8\n", "0\n", "3\n")
      end
      it 'shows prompt once and caution three times' do
        prompt = 'Please enter the column where you want to put your pieces.'
        caution = 'Please enter a valid move'
        expect(player).to receive(:puts).with(prompt).once
        expect(player).to receive(:puts).with(caution).exactly(3).times
        pieces = [%w[_ _ _ o _ _ _], %w[_ _ _ o _ _ _], %w[_ _ _ x _ _ _], %w[_ _ _ o _ _ _], %w[_ _ _ x _ _ _]]
        player.get_move(pieces)
      end
      it 'returns correct' do
        pieces = [%w[_ _ _ o _ _ _], %w[_ _ _ o _ _ _], %w[_ _ _ x _ _ _], %w[_ _ _ o _ _ _], %w[_ _ _ x _ _ _]]
        expect(player.get_move(pieces)).to eq(3)
      end
      it 'update move' do
        pieces = [%w[_ _ _ o _ _ _], %w[_ _ _ o _ _ _], %w[_ _ _ x _ _ _], %w[_ _ _ o _ _ _], %w[_ _ _ x _ _ _]]
        player.get_move(pieces)
        expect(player.instance_variable_get(:@move)).to eq(3)
      end
    end
  end
end
