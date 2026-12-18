require 'mag_writer'
require 'pp'

RSpec.describe MagWriter do
  let(:bk_file) do
    f = BkFile.new
    f.start_address = 0o1000
    f.length = 0o2000
    f.body = Array.new(f.length, 0b10101010)
    f.name = 'TESTtest123'
    f
  end

  context "in sinde mode" do
    let(:writer) { MagWriter.new(bk_file) }

    it "should populate the butter successfully" do
      expect { writer.write_to_buffer }.not_to raise_error

      samples = PP.pp(writer.buffer.samples, '')
      expect(samples).to be_same_value_as(:log => 'spec/result_data/mag_write_buffer_sine.ref')
    end
  end

  context "in sinde mode" do
    let(:writer) { MagWriter.new(bk_file, mode: :square) }

    it "should populate the butter successfully" do        
      expect { writer.write_to_buffer }.not_to raise_error

      samples = PP.pp(writer.buffer.samples, '')
      expect(samples).to be_same_value_as(:log => 'spec/result_data/mag_write_buffer_square.ref')
    end
  end

end
