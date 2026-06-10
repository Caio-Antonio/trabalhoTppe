ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    # Execução sequencial para evitar condições de corrida entre os testes.
    parallelize(workers: 1)

    fixtures :all

    def build_records(pairs)
      pairs.map { |id, name| AuthorRecord.new(id: id, name: name) }
    end

    def assert_unified(expected_pairs, actual_records)
      expected = expected_pairs.map { |id, name| { id: id, name: name } }
      actual = actual_records.map(&:to_h)
      assert_equal expected, actual
    end
  end
end
