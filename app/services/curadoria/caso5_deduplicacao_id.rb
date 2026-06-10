module Curadoria
  # Caso 5: deduplica registros com IDs distintos para o mesmo autor.
  class Caso5DeduplicacaoId
    include NameUtils

    def unify(records)
      raise ArgumentError, "lista de registros não pode ser vazia" if records.nil? || records.empty?

      records = records.map { |record| ensure_author_record(record) }

      cluster_by_identity(records).flat_map do |group|
        canonical_id = group.map(&:id).min
        canonical_name = group.find { |record| record.id == canonical_id }.name
        group.map { |_record| AuthorRecord.new(id: canonical_id, name: canonical_name) }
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

    def cluster_by_identity(records)
      records.group_by { |record| fold_for_comparison(record.name) }.values
    end
  end
end
