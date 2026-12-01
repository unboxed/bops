# Frozen_string_literal: true

class ValidateForeignKeyUserToEnforcementActivity < ActiveRecord::Migration[8.1]
  def change
    validate_foreign_key :enforcement_activities, :users
  end
end
