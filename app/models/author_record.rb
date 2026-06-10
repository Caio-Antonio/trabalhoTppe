# Representa um registro de autor com identificador e nome.
class AuthorRecord
  attr_reader :id, :name

  def initialize(id:, name:)
    raise ArgumentError, "id não pode ser nulo" if id.nil?
    raise ArgumentError, "nome não pode ser nulo ou vazio" if name.nil? || name.to_s.strip.empty?

    @id = id
    @name = name.to_s.strip
  end

  def ==(other)
    other.is_a?(self.class) && id == other.id && name == other.name
  end

  def eql?(other)
    self == other
  end

  def hash
    [id, name].hash
  end

  def to_h
    { id: id, name: name }
  end
end
