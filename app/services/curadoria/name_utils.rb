module Curadoria
  module NameUtils
    PARTICLES = %w[de da do das dos e].freeze
    APOSTROPHE_PATTERN = /[`´'\u2018\u2019\u02BC]/

    module_function

    def fold_for_comparison(name)
      name.to_s
          .encode("UTF-8", invalid: :replace, undef: :replace)
          .unicode_normalize(:nfd)
          .gsub(/\p{M}/, "")
          .gsub(APOSTROPHE_PATTERN, "'")
          .gsub(/[.,]/, " ")
          .downcase
          .gsub(/\s+/, " ")
          .strip
    end

    def fix_apostrophe(name)
      name.gsub(APOSTROPHE_PATTERN, "'")
    end

    def tokenize(name)
      fix_apostrophe(name).gsub(/[,.]/, " ").split(/\s+/).reject(&:empty?)
    end

    def particle?(token)
      PARTICLES.include?(token.downcase.gsub(".", ""))
    end

    def diacritic_count(name)
      name.encode("UTF-8", invalid: :replace, undef: :replace).unicode_normalize(:nfd).count("\p{M}")
    end

    def initials_from_tokens(tokens)
      tokens.reject { |token| particle?(token) }.map { |token| token[0].downcase }
    end

    def select_richest_name(names)
      names
        .map { |name| fix_apostrophe(name) }
        .max_by { |name| [diacritic_count(name), name.length, name] }
    end

    def surname_from_full_name(tokens)
      tokens.last
    end
  end
end
