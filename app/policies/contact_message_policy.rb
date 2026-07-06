class ContactMessagePolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      return scope.none unless user&.backoffice_role?

      scope.all
    end
  end

  def index?
    user&.backoffice_role?
  end

  def show?
    user&.backoffice_role?
  end

  def update?
    user&.backoffice_role?
  end
end
