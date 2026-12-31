# frozen_string_literal: true

require_relative 'enumerable'

RSpec.describe 'Enumerable Tests' do
  let(:numbers) { [1, 2, 3, 4, 5] }

  context '#my_each' do
    it 'should yield each element in order' do
      result = []
      numbers.my_each { |number| result << number }

      expect(result).to eq [1, 2, 3, 4, 5]
    end

    it 'should return the original array' do
      result = numbers.my_each { |number| number * 2 }

      expect(result).to be numbers
    end

    context 'When the array is empty' do
      it 'should return the empty array without yielding' do
        result = [].my_each { raise 'The block should not be called' }

        expect(result).to eq []
      end
    end
  end

  context '#my_each_with_index' do
    it 'should yield each element with its index in order' do
      result = []
      numbers.my_each_with_index { |number, index| result << [number, index] }

      expect(result).to eq [[1, 0], [2, 1], [3, 2], [4, 3], [5, 4]]
    end

    it 'should return the original array' do
      result = numbers.my_each_with_index { |number, index| number + index }

      expect(result).to be numbers
    end

    context 'When the array is empty' do
      it 'should return the empty array without yielding' do
        result = [].my_each_with_index { raise 'The block should not be called' }

        expect(result).to eq []
      end
    end
  end

  context '#my_select' do
    it 'should return the matching elements in their original order' do
      result = numbers.my_select { |number| number.odd? }

      expect(result).to eq [1, 3, 5]
    end

    it 'should return every element when all elements match' do
      result = numbers.my_select { |number| number.positive? }

      expect(result).to eq [1, 2, 3, 4, 5]
    end

    it 'should return an empty array when no elements match' do
      result = numbers.my_select { |number| number > 10 }

      expect(result).to eq []
    end

    it 'should leave the original array unchanged' do
      numbers.my_select { |number| number.even? }

      expect(numbers).to eq [1, 2, 3, 4, 5]
    end

    context 'When the array is empty' do
      it 'should return an empty array without yielding' do
        result = [].my_select { raise 'The block should not be called' }

        expect(result).to eq []
      end
    end
  end

  context '#my_all?' do
    it 'should return true when every element matches' do
      expect(numbers.my_all? { |number| number < 6 }).to eq true
    end

    it 'should return false when only some elements match' do
      expect(numbers.my_all? { |number| number.odd? }).to eq false
    end

    it 'should return false when no elements match' do
      expect(numbers.my_all? { |number| number > 10 }).to eq false
    end

    context 'When the array is empty' do
      it 'should return true without yielding' do
        result = [].my_all? { raise 'The block should not be called' }

        expect(result).to eq true
      end
    end
  end

  context '#my_none?' do
    it 'should return true when no elements match' do
      expect(numbers.my_none? { |number| number > 10 }).to eq true
    end

    it 'should return false when at least one element matches' do
      expect(numbers.my_none? { |number| number == 3 }).to eq false
    end

    context 'When the array is empty' do
      it 'should return true without yielding' do
        result = [].my_none? { raise 'The block should not be called' }

        expect(result).to eq true
      end
    end
  end

  context '#my_count' do
    context 'When called without an argument or a block' do
      it 'should return the number of elements' do
        expect(numbers.my_count).to eq 5
      end

      it 'should return zero for an empty array' do
        expect([].my_count).to eq 0
      end
    end

    context 'When called with an item' do
      it 'should count every occurrence of the item' do
        expect([1, 2, 2, 3, 2].my_count(2)).to eq 3
      end

      it 'should return zero when the item is absent' do
        expect(numbers.my_count(10)).to eq 0
      end

      it 'should count nil values when nil is explicitly provided' do
        expect([nil, 1, nil, false].my_count(nil)).to eq 2
      end
    end

    context 'When called with a block' do
      it 'should count the matching elements' do
        expect(numbers.my_count { |number| number.even? }).to eq 2
      end

      it 'should use the block when an item is also provided' do
        result = numbers.my_count(1) { |number| number > 2 }

        expect(result).to eq 3
      end

      it 'should return zero for an empty array without yielding' do
        result = [].my_count { raise 'The block should not be called' }

        expect(result).to eq 0
      end
    end
  end

  context '#my_map' do
    it 'should return the transformed elements in order' do
      expect(numbers.my_map { |number| number * 2 }).to eq [2, 4, 6, 8, 10]
    end

    it 'should keep nil and false results in the returned array' do
      result = [1, 2].my_map { |number| number == 1 ? nil : false }

      expect(result).to eq [nil, false]
    end

    it 'should leave the original array unchanged' do
      numbers.my_map { |number| number * 2 }

      expect(numbers).to eq [1, 2, 3, 4, 5]
    end

    context 'When the array is empty' do
      it 'should return an empty array without yielding' do
        result = [].my_map { raise 'The block should not be called' }

        expect(result).to eq []
      end
    end
  end

  context '#my_inject' do
    it 'should use zero as the default initial value' do
      expect(numbers.my_inject { |sum, number| sum + number }).to eq 15
    end

    it 'should add to a supplied initial value' do
      expect(numbers.my_inject(10) { |sum, number| sum + number }).to eq 25
    end

    it 'should multiply the elements with an initial value of one' do
      expect(numbers.my_inject(1) { |product, number| product * number }).to eq 120
    end

    it 'should support a non-numeric initial value' do
      result = numbers.my_inject('') { |text, number| text + number.to_s }

      expect(result).to eq '12345'
    end

    context 'When the array is empty' do
      it 'should return zero when no initial value is supplied' do
        result = [].my_inject { raise 'The block should not be called' }

        expect(result).to eq 0
      end

      it 'should return the supplied initial value without yielding' do
        result = [].my_inject(10) { raise 'The block should not be called' }

        expect(result).to eq 10
      end
    end
  end

  context '#my_map_with_proc' do
    let(:double) { proc { |number| number * 2 } }

    it 'should apply the proc to each element in order' do
      expect(numbers.my_map_with_proc(double)).to eq [2, 4, 6, 8, 10]
    end

    it 'should leave the original array unchanged' do
      numbers.my_map_with_proc(double)

      expect(numbers).to eq [1, 2, 3, 4, 5]
    end

    context 'When the array is empty' do
      it 'should return an empty array without calling the proc' do
        procedure = proc { raise 'The proc should not be called' }

        expect([].my_map_with_proc(procedure)).to eq []
      end
    end
  end

  context '#my_map_with_proc_block' do
    let(:double) { proc { |number| number * 2 } }

    it 'should apply only the proc when no block is supplied' do
      expect(numbers.my_map_with_proc_block(double)).to eq [2, 4, 6, 8, 10]
    end

    it 'should apply the block to the results of the proc' do
      result = numbers.my_map_with_proc_block(double) { |number| number + 1 }

      expect(result).to eq [3, 5, 7, 9, 11]
    end

    context 'When the array is empty' do
      let(:procedure) { proc { raise 'The proc should not be called' } }

      it 'should return an empty array when no block is supplied' do
        expect([].my_map_with_proc_block(procedure)).to eq []
      end

      it 'should return an empty array without calling the proc or block' do
        result = [].my_map_with_proc_block(procedure) { raise 'The block should not be called' }

        expect(result).to eq []
      end
    end
  end

  context 'When the collection is a Hash' do
    let(:collection) { { first: 1, second: 2 } }

    it '#my_each should yield each key and value in insertion order' do
      result = []
      collection.my_each { |key, value| result << [key, value] }

      expect(result).to eq [[:first, 1], [:second, 2]]
    end

    it '#my_each_with_index should yield each entry with its index' do
      result = []
      collection.my_each_with_index { |entry, index| result << [entry, index] }

      expect(result).to eq [[[:first, 1], 0], [[:second, 2], 1]]
    end
  end
end
