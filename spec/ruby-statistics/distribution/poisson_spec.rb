require 'spec_helper'

describe RubyStatistics::Distribution::Poisson do
  describe '#probability_mass_function' do
    it 'returns the expected values using the poisson distribution' do
      results = [0.271, 0.271, 0.180, 0.090, 0.036]
      poisson = described_class.new(2) # lambda: 2

      (1..5).each_with_index do |number, index|
        expect(poisson.probability_mass_function(number)).to be_within(0.001).of(results[index])
      end
    end
  end

  describe '#cumulative_function' do
    it 'returns the expected values using the poisson distribution' do
      results = [0.406, 0.677, 0.857, 0.947, 0.983]
      poisson = described_class.new(2) # lambda: 2

      (1..5).each_with_index do |number, index|
        expect(poisson.cumulative_function(number)).to be_within(0.001).of(results[index])
      end
    end

    it 'returns e^-lambda for zero occurrences' do
      [1, 4, 10].each do |l|
        expect(described_class.new(l).cumulative_function(0)).to be_within(1.0e-9).of(Math.exp(-l))
      end
    end
  end

  describe '#mean' do
    it 'returns the lambda value specified at initialization time' do
      l = rand(10)
      poisson = described_class.new(l)

      expect(poisson.mean).to eq l
    end
  end

  describe '#variance' do
    it 'returns the lambda value specified at initialization time' do
      l = rand(10)
      poisson = described_class.new(l)

      expect(poisson.mean).to eq l
    end
  end
end
