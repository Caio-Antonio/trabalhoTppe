module Curadoria
  # Caso 2: unifica nomes completos com versões abreviadas (sobrenome + iniciais).
  class Caso2SobrenomeIniciais
    include NameUtils

    def unify(records)
      raise ArgumentError, "lista de registros não pode ser vazia" if records.nil? || records.empty?

      records = records.map { |record| ensure_author_record(record) }

      cluster_by_author_signature(records).flat_map do |group|
        canonical = select_full_name(group.map(&:name))
        group.map { |record| AuthorRecord.new(id: record.id, name: canonical) }
      end
    end

    def equivalent?(name1, name2)
      author_signature(name1) == author_signature(name2)
    end

    private

    def ensure_author_record(record)
      return record if record.is_a?(AuthorRecord)

      AuthorRecord.new(id: record[:id], name: record[:name])
    end

    def cluster_by_author_signature(records)
      records.group_by { |record| author_signature(record.name) }.values
    end

    def select_full_name(names)
      names.max_by { |name| [full_name_score(name), natural_order_score(name), name.length, name] }
    end

    def natural_order_score(name)
      inverted_full_name_format?(tokenize(name)) ? 0 : 1
    end

    def full_name_score(name)
      tokenize(name).count { |token| token.gsub(".", "").length > 1 }
    end

    def author_signature(name)
      tokens = tokenize(name)
      surname, initials, = extract_name_parts(tokens)
      [fold_for_comparison(surname), initials.sort.join].join("|")
    end

    def extract_name_parts(tokens)
      if grouped_initials_surname_format?(tokens)
        parts_from_grouped_initials_surname(tokens)
      elsif inverted_full_name_format?(tokens)
        parts_from_inverted_full_name(tokens)
      elsif abbreviated_surname_first?(tokens)
        parts_from_abbreviated_surname_first(tokens)
      elsif abbreviated_surname_last?(tokens)
        parts_from_abbreviated_surname_last(tokens)
      else
        parts_from_natural_full_name(tokens)
      end
    end

    def parts_from_grouped_initials_surname(tokens)
      surname = tokens.last
      initials = tokens.first.gsub(".", "").chars.map(&:downcase)
      [surname, initials, []]
    end

    def parts_from_inverted_full_name(tokens)
      surname = tokens.first
      initials = tokens[1..].reject { |token| particle?(token) }.map { |token| token[0].downcase }
      particles = tokens.select { |token| particle?(token) }.map(&:downcase)
      [surname, initials, particles]
    end

    def parts_from_abbreviated_surname_first(tokens)
      surname = tokens.first
      initials = tokens[1..].flat_map { |token| initials_from_token(token) }
      [surname, initials, []]
    end

    def parts_from_abbreviated_surname_last(tokens)
      surname = tokens.last
      initials = tokens[0...-1].flat_map { |token| initials_from_token(token) }
      [surname, initials, []]
    end

    def parts_from_natural_full_name(tokens)
      surname = surname_from_full_name(tokens)
      initials = initials_from_tokens(tokens[0...-1])
      particles = tokens[0...-1].select { |token| particle?(token) }.map(&:downcase)
      [surname, initials, particles]
    end

    def initials_from_token(token)
      clean = token.gsub(".", "")
      return clean.chars.map(&:downcase) if grouped_initials_token?(clean)

      [clean[0].downcase]
    end

    def grouped_initials_token?(token)
      clean = token.gsub(".", "")
      clean.length >= 2 && clean.chars.all? { |char| char.match?(/[A-Za-z]/) }
    end

    def grouped_initials_surname_format?(tokens)
      return false unless tokens.length == 2

      first_clean = tokens.first.gsub(".", "")
      first_clean.length.between?(2, 4) &&
        first_clean.upcase == first_clean &&
        tokens.last.gsub(".", "").length > 1
    end

    def inverted_full_name_format?(tokens)
      tokens.length >= 2 &&
        tokens.first.gsub(".", "").length > 1 &&
        tokens[1].gsub(".", "").length > 1 &&
        !particle?(tokens[1]) &&
        !abbreviated_surname_first?(tokens) &&
        !abbreviated_surname_last?(tokens) &&
        tokens[1..].none? { |token| token.gsub(".", "").length == 1 }
    end

    def abbreviated_surname_first?(tokens)
      tokens.length > 1 &&
        tokens.first.gsub(".", "").length > 1 &&
        tokens[1..].all? { |token| token.gsub(".", "").length == 1 }
    end

    def abbreviated_surname_last?(tokens)
      tokens.length > 1 &&
        tokens.last.gsub(".", "").length > 1 &&
        tokens[0...-1].all? { |token| token.gsub(".", "").length == 1 }
    end
  end
end
