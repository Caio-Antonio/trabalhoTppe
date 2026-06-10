require "test_helper"

module Curadoria
  class Caso4IniciaisAgrupadasTest < ActiveSupport::TestCase
    setup do
      @service = Caso4IniciaisAgrupadas.new
    end

    # Suite: Caso 4 — Iniciais agrupadas + sobrenome
    class IniciaisAgrupadasSuite < Curadoria::Caso4IniciaisAgrupadasTest
      CATEGORY = :iniciais_agrupadas

      [
        [
          "Vanilda Cristina Junior e VC Junior",
          [
            [763_027, "Vanilda Cristina Junior"],
            [763_027, "VC Junior"]
          ],
          [
            [763_027, "Vanilda Cristina Junior"],
            [763_027, "Vanilda Cristina Junior"]
          ]
        ],
        [
          "Sérgio Henrique Guaraldi e SH Guaraldi",
          [
            [243_350, "Sérgio Henrique Guaraldi"],
            [954_057, "SH Guaraldi"]
          ],
          [
            [243_350, "Sérgio Henrique Guaraldi"],
            [954_057, "Sérgio Henrique Guaraldi"]
          ]
        ],
        [
          "Ana de Mattos Seabra e AM Seabra",
          [
            [28_372, "Ana de Mattos Seabra"],
            [582_585, "AM Seabra"]
          ],
          [
            [28_372, "Ana de Mattos Seabra"],
            [582_585, "Ana de Mattos Seabra"]
          ]
        ],
        [
          "Vanilda com variação Júnior/Junior e iniciais agrupadas",
          [
            [763_027, "Vanilda Cristina Junior"],
            [335_284, "Vanilda Cristina Júnior"],
            [335_284, "VC Junior"]
          ],
          [
            [763_027, "Vanilda Cristina Júnior"],
            [335_284, "Vanilda Cristina Júnior"],
            [335_284, "Vanilda Cristina Júnior"]
          ]
        ]
      ].each_with_index do |(description, input, expected), index|
        test "#{CATEGORY} conjunto #{index + 1}: #{description}" do
          result = @service.unify(build_records(input))
          assert_unified(expected, result)
        end
      end
    end

    class IniciaisAgrupadasExcecoesSuite < Curadoria::Caso4IniciaisAgrupadasTest
      test "lança ArgumentError para lista vazia" do
        assert_raises(ArgumentError) { @service.unify([]) }
      end
    end
  end
end
