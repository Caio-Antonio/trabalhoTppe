# Trabalho Prático 1 — Curadoria de Nomes em Repositórios Científicos

## Integrantes

| Nome | Matrícula |
|------|-----------|
| _Caio Antonio_ | _221031130_ |


## Linguagem

**Ruby** com framework **Ruby on Rails 8.0.5** (orientação a objetos via classes de serviço e modelos de valor).

## Framework de testes

**Minitest** (integrado ao Rails 8.0.5, via `ActiveSupport::TestCase`).

Recursos utilizados:

- **Suítes de testes:** cada caso possui uma classe de suíte dedicada (ex.: `TypografiaSuite`, `SobrenomeIniciaisSuite`).
- **Categorias:** identificadas por constantes (`CATEGORY = :tipografia`, etc.) nos nomes dos testes.
- **Testes parametrizados:** cada suíte define múltiplos conjuntos de dados via arrays iterados com `each_with_index`.
- **Testes de exceção:** classes `*ExcecoesSuite` validam `ArgumentError` com `assert_raises`.

## Estrutura do projeto

```
app/
  models/author_record.rb          # Valor objeto (id, nome)
  services/curadoria/
    name_utils.rb                  # Utilitários compartilhados
    caso1_typografia.rb            # Caso 1 — diferenças tipográficas
    caso2_sobrenome_iniciais.rb    # Caso 2 — sobrenome + iniciais
    caso3_particulas.rb            # Caso 3 — partículas "de"
    caso4_iniciais_agrupadas.rb    # Caso 4 — iniciais agrupadas
    caso5_deduplicacao_id.rb       # Caso 5 — deduplicação de IDs

test/services/curadoria/
    caso1_typografia_test.rb
    caso2_sobrenome_iniciais_test.rb
    caso3_particulas_test.rb
    caso4_iniciais_agrupadas_test.rb
    caso5_deduplicacao_id_test.rb
    curadoria_test_suite.rb        # Suíte agregada
```

## Pré-requisitos

- Ruby 3.x (ver `.ruby-version`)
- Bundler

## Instalação

```bash
bundle install
```

## Execução dos testes

Executar toda a suíte de testes:

```bash
bundle exec rails test
```

Executar os testes de um caso específico:

```bash
bundle exec rails test test/services/curadoria/caso1_typografia_test.rb
bundle exec rails test test/services/curadoria/caso2_sobrenome_iniciais_test.rb
bundle exec rails test test/services/curadoria/caso3_particulas_test.rb
bundle exec rails test test/services/curadoria/caso4_iniciais_agrupadas_test.rb
bundle exec rails test test/services/curadoria/caso5_deduplicacao_id_test.rb
```

Executar com saída verbosa:

```bash
bundle exec rails test -v
```

## Casos implementados

| Caso | Classe | Descrição |
|------|--------|-----------|
| 1 | `Curadoria::Caso1Typografia` | Unifica grafias (acentos, apóstrofos, cedilha) |
| 2 | `Curadoria::Caso2SobrenomeIniciais` | Relaciona nomes completos a abreviações com sobrenome e iniciais |
| 3 | `Curadoria::Caso3Particulas` | Restaura partículas "de" e expande abreviações intermediárias |
| 4 | `Curadoria::Caso4IniciaisAgrupadas` | Relaciona iniciais agrupadas (ex.: `SH Guaraldi`) ao nome completo |
| 5 | `Curadoria::Caso5DeduplicacaoId` | Mapeia registros duplicados para o menor ID |

## Exemplo de uso

```ruby
service = Curadoria::Caso1Typografia.new

records = [
  AuthorRecord.new(id: 31_299, name: "Monica Hirata Sant`anna"),
  AuthorRecord.new(id: 433_095, name: "Mônica Hirata Sant'anna")
]

service.unify(records)
# => ambos com nome "Mônica Hirata Sant'anna"
```
