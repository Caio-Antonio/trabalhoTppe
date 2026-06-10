require "test_helper"

module Curadoria
  class Caso5DeduplicacaoIdTest < ActiveSupport::TestCase
    setup do
      @service = Caso5DeduplicacaoId.new
    end

    # Suite: Caso 5 — IDs diferentes para o mesmo autor
    class DeduplicacaoIdSuite < Curadoria::Caso5DeduplicacaoIdTest
      CATEGORY = :deduplicacao_id

      [
        [
          "Raphael Gonçalves Viana com múltiplos IDs",
          [
            [312_98, "Raphael Goncalves Viana"],
            [433_094, "Raphael Gonçalves Viana"],
            [549_243, "Raphael Gonçalves Viana"],
            [608_297, "Raphael Gonçalves Viana"],
            [746_938, "Raphael Gonçalves Viana"]
          ],
          [
            [312_98, "Raphael Goncalves Viana"],
            [312_98, "Raphael Goncalves Viana"],
            [312_98, "Raphael Goncalves Viana"],
            [312_98, "Raphael Goncalves Viana"],
            [312_98, "Raphael Goncalves Viana"]
          ]
        ],
        [
          "Lílian Luíza Viana Vieira com IDs distintos",
          [
            [899_639, "Lilian Luiza Viana Vieira"],
            [243_351, "Lílian Luíza Viana Vieira"],
            [663_795, "Lílian Luíza Viana Vieira"]
          ],
          [
            [243_351, "Lílian Luíza Viana Vieira"],
            [243_351, "Lílian Luíza Viana Vieira"],
            [243_351, "Lílian Luíza Viana Vieira"]
          ]
        ],
        [
          "Yuri Vieira Faria com mesmo ID repetido",
          [
            [713_897, "Yuri Vieira Faria"],
            [713_897, "Yuri Vieira Faria"],
            [713_897, "Yuri Vieira Faria"]
          ],
          [
            [713_897, "Yuri Vieira Faria"],
            [713_897, "Yuri Vieira Faria"],
            [713_897, "Yuri Vieira Faria"]
          ]
        ],
        [
          "Sérgio Henrique Guaraldi com IDs duplicados",
          [
            [243_350, "Sérgio Henrique Guaraldi"],
            [954_057, "Sérgio Henrique Guaraldi"],
            [954_057, "Sergio Henrique Guaraldi"]
          ],
          [
            [243_350, "Sérgio Henrique Guaraldi"],
            [243_350, "Sérgio Henrique Guaraldi"],
            [243_350, "Sérgio Henrique Guaraldi"]
          ]
        ]
      ].each_with_index do |(description, input, expected), index|
        test "#{CATEGORY} conjunto #{index + 1}: #{description}" do
          result = @service.unify(build_records(input))
          assert_unified(expected, result)
        end
      end
    end

    class DeduplicacaoIdExcecoesSuite < Curadoria::Caso5DeduplicacaoIdTest
      test "lança ArgumentError para lista vazia" do
        assert_raises(ArgumentError) { @service.unify([]) }
      end
    end
  end
end
