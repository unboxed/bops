# Frozen_string_literal: true

class AddUserToEnforcementActivity < ActiveRecord::Migration[8.1]
  disable_ddl_transaction!

  def change
    add_reference :enforcement_activities, :user, null: true, index: {algorithm: :concurrently}
  end
end
