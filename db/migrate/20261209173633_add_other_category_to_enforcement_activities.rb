# frozen_string_literal: true

class AddOtherCategoryToEnforcementActivities < ActiveRecord::Migration[8.1]
  def change
    add_column :enforcement_activities, :other_category, :string
  end
end
