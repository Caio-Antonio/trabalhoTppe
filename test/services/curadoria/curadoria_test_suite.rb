require "test_helper"
require_relative "caso1_typografia_test"
require_relative "caso2_sobrenome_iniciais_test"
require_relative "caso3_particulas_test"
require_relative "caso4_iniciais_agrupadas_test"
require_relative "caso5_deduplicacao_id_test"

# Suíte agregada que agrupa todos os casos de curadoria de nomes.
module Curadoria
  class CuradoriaTestSuite < ActiveSupport::TestCase
    test "suíte completa de curadoria está carregada" do
      suites = [
        Caso1TypografiaTest::TypografiaSuite,
        Caso2SobrenomeIniciaisTest::SobrenomeIniciaisSuite,
        Caso3ParticulasTest::ParticulasSuite,
        Caso4IniciaisAgrupadasTest::IniciaisAgrupadasSuite,
        Caso5DeduplicacaoIdTest::DeduplicacaoIdSuite
      ]

      assert_equal 5, suites.size
      suites.each do |suite|
        assert suite.instance_methods(false).any? { |method| method.to_s.start_with?("test_") }
      end
    end
  end
end
