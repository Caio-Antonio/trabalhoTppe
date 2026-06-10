require "test_helper"

module Curadoria
  class Caso1TypografiaTest < ActiveSupport::TestCase
    setup do
      @service = Caso1Typografia.new
    end

    # Suite: Caso 1 — Diferenças tipográficas
    class TypografiaSuite < Curadoria::Caso1TypografiaTest
      CATEGORY = :tipografia

      [
        [
          "Monica/Mônica e apóstrofos de Sant'anna",
          [
            [31_299, "Monica Hirata Sant`anna"],
            [433_095, "Mônica Hirata Sant'anna"]
          ],
          [
            [31_299, "Mônica Hirata Sant'anna"],
            [433_095, "Mônica Hirata Sant'anna"]
          ]
        ],
        [
          "Sergio/Sérgio sem acento",
          [
            [554_799, "Sergio Henrique Guaraldi"],
            [243_350, "Sérgio Henrique Guaraldi"]
          ],
          [
            [554_799, "Sérgio Henrique Guaraldi"],
            [243_350, "Sérgio Henrique Guaraldi"]
          ]
        ],
        [
          "Veronica/Verônica e Goncalves/Gonçalves",
          [
            [31_303, "Veronica de Oliveira Moreira"],
            [243_352, "Verônica de Oliveira Moreira"],
            [312_98, "Raphael Goncalves Viana"],
            [433_094, "Raphael Gonçalves Viana"]
          ],
          [
            [31_303, "Verônica de Oliveira Moreira"],
            [243_352, "Verônica de Oliveira Moreira"],
            [312_98, "Raphael Gonçalves Viana"],
            [433_094, "Raphael Gonçalves Viana"]
          ]
        ],
        [
          "Lilian/Lílian com variação de acento",
          [
            [899_639, "Lilian Luiza Viana Vieira"],
            [243_351, "Lílian Luíza Viana Vieira"]
          ],
          [
            [899_639, "Lílian Luíza Viana Vieira"],
            [243_351, "Lílian Luíza Viana Vieira"]
          ]
        ]
      ].each_with_index do |(description, input, expected), index|
        test "#{CATEGORY} conjunto #{index + 1}: #{description}" do
          result = @service.unify(build_records(input))
          assert_unified(expected, result)
        end
      end
    end

    class TipografiaExcecoesSuite < Curadoria::Caso1TypografiaTest
      test "lança ArgumentError para lista vazia" do
        assert_raises(ArgumentError) { @service.unify([]) }
      end

      test "lança ArgumentError para lista nula" do
        assert_raises(ArgumentError) { @service.unify(nil) }
      end
    end
  end
end
