require_relative "../../lib/log_stuff"

describe LogStuff do
  %i[fatal error warn info debug].each do |severity|
    describe ".#{severity}" do
      it "forwards the severity, arguments and message block to log" do
        fields = { question_id: 123 }
        message = proc { "Logging a question" }

        expect(described_class).to receive(:log).with(severity, :import, fields) do |&block|
          expect(block).to equal(message)
          :logged
        end

        expect(described_class.public_send(severity, :import, fields, &message)).to eq(:logged)
      end
    end
  end

  it "does not log without a message block" do
    expect(described_class).not_to receive(:use_logstasher?)

    expect(described_class.info(:import)).to be_nil
  end
end
