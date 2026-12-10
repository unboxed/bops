# Frozen_string_literal: true

class AddForeignKeyUserToEnforcementActivity < ActiveRecord::Migration[8.1]
  def change
    add_foreign_key :enforcement_activities, :users, validate: false
  end
end
