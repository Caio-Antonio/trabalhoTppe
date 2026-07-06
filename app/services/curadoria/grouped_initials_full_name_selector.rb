module Curadoria
  # Extrai a lógica de seleção do nome canônico completo (Caso 4).
  class GroupedInitialsFullNameSelector
    include NameUtils

    def select(names)
      names.max_by { |name| [tokenize(name).length, diacritic_count(name), name.length, name] }
    end
  end
end
