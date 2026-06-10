module Curadoria
  # Caso 4: unifica iniciais agrupadas com o nome completo (ex.: "SH Guaraldi").
  class Caso4IniciaisAgrupadas
    include NameUtils

    def unify(records)
      raise ArgumentError, "lista de registros não pode ser vazia" if records.nil? || records.empty?

      records = records.map { |record| ensure_author_record(record) }

      cluster_by_grouped_signature(records).flat_map do |group|
        canonical = select_full_name(group.map(&:name))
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

    def select_full_name(names)
      names.max_by { |name| [tokenize(name).length, diacritic_count(name), name.length, name] }
    end

    def grouped_signature(name)
      tokens = tokenize(name)

      if grouped_initials_format?(tokens)
        surname = fold_for_comparison(tokens.last)
        initials = tokens.first.gsub(".", "").chars.map(&:downcase).sort.join
        return "#{surname}|#{initials}"
      end

      surname = fold_for_comparison(surname_from_full_name(tokens))
      initials = initials_from_tokens(tokens[0...-1]).sort.join
      "#{surname}|#{initials}"
    end

    def grouped_initials_format?(tokens)
      return false unless tokens.length == 2

      first_clean = tokens.first.gsub(".", "")
      first_clean.length.between?(2, 4) &&
        first_clean.upcase == first_clean &&
        tokens.last.gsub(".", "").length > 1
    end
  end
end
