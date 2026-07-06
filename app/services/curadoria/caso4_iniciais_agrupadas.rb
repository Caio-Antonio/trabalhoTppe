module Curadoria
  # Caso 4: unifica iniciais agrupadas com o nome completo (ex.: "SH Guaraldi").
  class Caso4IniciaisAgrupadas
    include NameUtils

    def initialize(signature_builder: GroupedInitialsSignatureBuilder.new,
                   full_name_selector: GroupedInitialsFullNameSelector.new)
      @signature_builder = signature_builder
      @full_name_selector = full_name_selector
    end

    def unify(records)
      raise ArgumentError, "lista de registros não pode ser vazia" if records.nil? || records.empty?

      records = records.map { |record| ensure_author_record(record) }

      cluster_by_grouped_signature(records).flat_map do |group|
        canonical = @full_name_selector.select(group.map(&:name))
        group.map { |record| AuthorRecord.new(id: record.id, name: canonical) }
      end
    end

    def equivalent?(name1, name2)
      grouped_signature(name1) == grouped_signature(name2)
    end

    private

    def ensure_author_record(record)
      return record if record.is_a?(AuthorRecord)

      AuthorRecord.new(id: record[:id], name: record[:name])
    end

    def cluster_by_grouped_signature(records)
      records.group_by { |record| grouped_signature(record.name) }.values
    end

    def grouped_signature(name)
      @signature_builder.build(name)
    end
  end
end
