require_relative '../citizen'

describe Citizen do
  describe '#can_vote?' do
    it 'returns true if the citizen is 18 years old' do
      citizen = Citizen.new('', '', 18)
      expect(citizen.can_vote?).to eq(true)
    end

    it 'returns false if the citizen is less than 18 years old' do
      citizen = Citizen.new('', '', 17)
      expect(citizen.can_vote?).to eq(false)
    end
  end

  describe '#full_name' do
    it 'should interpolate first name and last name inside the returned String' do
      citizen = Citizen.new('Harry', 'Potter', 18)
      expect(citizen.full_name).to eq('Harry Potter')
    end

    it 'should capitalize downcase names' do
      citizen = Citizen.new('harry', 'potter', 18)
      expect(citizen.full_name).to eq('Harry Potter')
    end

    it 'should capitalize upcase names' do
      citizen = Citizen.new('HARRY', 'POTTER', 18)
      expect(citizen.full_name).to eq('Harry Potter')
    end

    it 'should capitalize zoomer-cased names' do
      citizen = Citizen.new('hARry', 'pOttER', 18)
      expect(citizen.full_name).to eq('Harry Potter')
    end
  end
end
