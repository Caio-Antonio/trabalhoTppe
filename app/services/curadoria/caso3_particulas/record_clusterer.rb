module Curadoria
  class Caso3Particulas
    # Method Object: encapsula o agrupamento de registros por equivalência de partículas.
    class RecordClusterer
      def initialize(records:, all_names:, equivalence_checker:)
        @records = records
        @all_names = all_names
        @equivalence_checker = equivalence_checker
      end

      def call
        groups = []

        @records.each do |record|
          group = find_matching_group(groups, record)

          if group
            group << record
          else
            groups << [record]
          end
        end

        groups
      end

      private

      def find_matching_group(groups, record)
        groups.find do |existing|
          @equivalence_checker.call(
            record.name,
            existing.first.name,
            context: @all_names
          )
        end
      end
    end
  end
end
