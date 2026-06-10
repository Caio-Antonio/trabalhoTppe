require "test_helper"

module Curadoria
  class Caso3ParticulasTest < ActiveSupport::TestCase
    setup do
      @service = Caso3Particulas.new
    end

    # Suite: Caso 3 — Partículas "de" e abreviações opcionais
    class ParticulasSuite < Curadoria::Caso3ParticulasTest
      CATEGORY = :particulas

      [
        [
          "Luiz de Oliveira de Souza com omissão de partículas",
          [
            [746_937, "Luiz de Oliveira de Souza"],
            [608_296, "Luiz Oliveira Souza"],
            [549_242, "Luiz de O. de Souza"]
          ],
          [
            [746_937, "Luiz de Oliveira de Souza"],
            [608_296, "Luiz de Oliveira de Souza"],
            [549_242, "Luiz de Oliveira de Souza"]
          ]
        ],
        [
          "Formato invertido com partícula",
          [
            [549_242, "Souza, Luiz de Oliveira"],
            [608_296, "Luiz Oliveira Souza"],
            [746_937, "Luiz de Oliveira de Souza"]
          ],
          [
            [549_242, "Luiz de Oliveira de Souza"],
            [608_296, "Luiz de Oliveira de Souza"],
            [746_937, "Luiz de Oliveira de Souza"]
          ]
        ],
        [
          "Souza L. O. com abreviação e partícula",
          [
            [31_297, "Souza, L. O."],
            [746_937, "Luiz de Oliveira de Souza"],
            [608_296, "Luiz Oliveira Souza"]
          ],
          [
            [31_297, "Luiz de Oliveira de Souza"],
            [746_937, "Luiz de Oliveira de Souza"],
            [608_296, "Luiz de Oliveira de Souza"]
          ]
        ],
        [
          "Partícula de omitida em nome completo",
          [
            [28_372, "Ana de Mattos Seabra"],
            [582_585, "Ana Mattos Seabra"]
          ],
          [
            [28_372, "Ana de Mattos Seabra"],
            [582_585, "Ana de Mattos Seabra"]
          ]
        ]
      ].each_with_index do |(description, input, expected), index|
        test "#{CATEGORY} conjunto #{index + 1}: #{description}" do
          result = @service.unify(build_records(input))
          assert_unified(expected, result)
        end
      end
    end

    class ParticulasExcecoesSuite < Curadoria::Caso3ParticulasTest
      test "lança ArgumentError para lista vazia" do
        assert_raises(ArgumentError) { @service.unify([]) }
      end
    end
  end
end
