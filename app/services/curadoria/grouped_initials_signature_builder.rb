module Curadoria
  # Extrai a lógica de assinatura para nomes com iniciais agrupadas (Caso 4).
  class GroupedInitialsSignatureBuilder
    include NameUtils

    def build(name)
      tokens = tokenize(name)

      if grouped_initials_format?(tokens)
        signature_from_grouped_initials(tokens)
      else
        signature_from_full_name(tokens)
      end
    end

    def grouped_initials_format?(tokens)
      return false unless tokens.length == 2

      first_clean = tokens.first.gsub(".", "")
      first_clean.length.between?(2, 4) &&
        first_clean.upcase == first_clean &&
        tokens.last.gsub(".", "").length > 1
    end

    private

    def signature_from_grouped_initials(tokens)
      surname = fold_for_comparison(tokens.last)
      initials = tokens.first.gsub(".", "").chars.map(&:downcase).sort.join
      "#{surname}|#{initials}"
    end

    def signature_from_full_name(tokens)
      surname = fold_for_comparison(surname_from_full_name(tokens))
      initials = initials_from_tokens(tokens[0...-1]).sort.join
      "#{surname}|#{initials}"
    end
  end
end
