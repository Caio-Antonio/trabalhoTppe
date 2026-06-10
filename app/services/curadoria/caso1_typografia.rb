module Curadoria
  # Caso 1: unifica diferenças tipográficas (acentuação, apóstrofos, cedilha).
  class Caso1Typografia
    include NameUtils

    def unify(records)
      raise ArgumentError, "lista de registros não pode ser vazia" if records.nil? || records.empty?

      records = records.map { |record| ensure_author_record(record) }

      cluster_by_typography(records).flat_map do |group|
        canonical = select_richest_name(group.map(&:name))
        group.map { |record| AuthorRecord.new(id: record.id, name: canonical) }
      end
    end

    def equivalent?(name1, name2)
      fold_for_comparison(name1) == fold_for_comparison(name2)
    end

    private

    def ensure_author_record(record)
      return record if record.is_a?(AuthorRecord)

      AuthorRecord.new(id: record[:id], name: record[:name])
    end

    def cluster_by_typography(records)
      records.group_by { |record| fold_for_comparison(record.name) }.values
    end
  end
end
