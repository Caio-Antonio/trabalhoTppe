module Curadoria
  # Caso 3: unifica variações com partículas "de" e pontos opcionais em abreviações.
  class Caso3Particulas
    include NameUtils

    def unify(records)
      raise ArgumentError, "lista de registros não pode ser vazia" if records.nil? || records.empty?

      records = records.map { |record| ensure_author_record(record) }
      all_names = records.map(&:name)

      cluster_records(records, all_names).flat_map do |group|
        canonical = select_canonical_with_particles(group.map(&:name), all_names)
        group.map { |record| AuthorRecord.new(id: record.id, name: canonical) }
      end
    end

    def equivalent?(name1, name2, context: [name1, name2])
      expanded_signature(name1, context) == expanded_signature(name2, context)
    end

    private

    def ensure_author_record(record)
      return record if record.is_a?(AuthorRecord)

      AuthorRecord.new(id: record[:id], name: record[:name])
    end

    def cluster_records(records, all_names)
      groups = []

      records.each do |record|
        group = groups.find do |existing|
          equivalent?(record.name, existing.first.name, context: all_names)
        end

        if group
          group << record
        else
          groups << [record]
        end
      end

      groups
    end

    def select_canonical_with_particles(names, context)
      fullest = names.max_by do |name|
        [particle_count(name), full_name_token_score(name), natural_order_score(name), name.length]
      end
      reference_core = reference_core_tokens(context)
      expanded_tokens = tokenize(fullest).map do |token|
        expand_token(token, reference_core)
      end
      expanded_tokens.join(" ")
    end

    def full_name_token_score(name)
      tokenize(name).count { |token| token.gsub(".", "").length > 1 }
    end

    def natural_order_score(name)
      tokens = tokenize(name)
      return 1 if tokens.length < 2

      first = tokens.first.downcase
      last = tokens.last.downcase
      first == last ? 0 : 1
    end

    def reference_core_tokens(names)
      names.map { |name| core_tokens(name) }.max_by { |tokens| tokens.map(&:length).sum }
    end

    def expand_token(token, reference_core)
      clean = token.gsub(".", "")
      return token if clean.length > 1 || particle?(token)

      reference_core.find { |reference| reference[0].casecmp?(clean[0]) } || token
    end

    def particle_count(name)
      tokenize(name).count { |token| particle?(token) }
    end

    def core_tokens(name)
      tokenize(name).reject { |token| particle?(token) }
    end

    def expanded_signature(name, context)
      reference_core = reference_core_tokens(context)
      core_tokens(name)
        .map { |token| fold_for_comparison(expand_token(token, reference_core)) }
        .sort
        .join("|")
    end
  end
end
