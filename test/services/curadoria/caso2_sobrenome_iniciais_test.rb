require "test_helper"

module Curadoria
  class Caso2SobrenomeIniciaisTest < ActiveSupport::TestCase
    setup do
      @service = Caso2SobrenomeIniciais.new
    end

    # Suite: Caso 2 — Sobrenome + iniciais
    class SobrenomeIniciaisSuite < Curadoria::Caso2SobrenomeIniciaisTest
      CATEGORY = :sobrenome_iniciais

      [
        [
          "Ana de Mattos Seabra e Seabra A M",
          [
            [28_372, "Ana de Mattos Seabra"],
            [582_585, "Seabra A M"]
          ],
          [
            [28_372, "Ana de Mattos Seabra"],
            [582_585, "Ana de Mattos Seabra"]
          ]
        ],
        [
          "Cassius de Souza e Souza C.",
          [
            [28_371, "Cassius de Souza"],
            [746_936, "Souza C."]
          ],
          [
            [28_371, "Cassius de Souza"],
            [746_936, "Cassius de Souza"]
          ]
        ],
        [
          "Variações com pontos e ordem invertida",
          [
            [28_372, "Ana de Mattos Seabra"],
            [582_585, "A. M. Seabra"],
            [582_585, "Seabra A. M."],
            [582_585, "AM Seabra"]
          ],
          [
            [28_372, "Ana de Mattos Seabra"],
            [582_585, "Ana de Mattos Seabra"],
            [582_585, "Ana de Mattos Seabra"],
            [582_585, "Ana de Mattos Seabra"]
          ]
        ],
        [
          "Formato sobrenome, nome com partícula",
          [
            [28_371, "Cassius de Souza"],
            [746_936, "C. Souza"],
            [746_936, "Souza, Cassius de"]
          ],
          [
            [28_371, "Cassius de Souza"],
            [746_936, "Cassius de Souza"],
            [746_936, "Cassius de Souza"]
          ]
        ]
      ].each_with_index do |(description, input, expected), index|
        test "#{CATEGORY} conjunto #{index + 1}: #{description}" do
          result = @service.unify(build_records(input))
          assert_unified(expected, result)
        end
      end
    end

    class SobrenomeIniciaisExcecoesSuite < Curadoria::Caso2SobrenomeIniciaisTest
      test "lança ArgumentError para lista vazia" do
        assert_raises(ArgumentError) { @service.unify([]) }
      end
    end
  end
end
