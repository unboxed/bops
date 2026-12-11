# frozen_string_literal: true

module BopsEnforcements
  module Tasks
    class AddInvestigationActivityForm < Form
      include DateValidateable

      self.task_actions = %w[add_activity]

      attribute :category, :string
      attribute :other_category, :string
      attribute :activity_date, :datetime
      attribute :title, :string
      attribute :details, :string

      validates :other_category, presence: true, if: -> { category == "other" }
      validates :activity_date, presence: true, date: {on_or_before: :current}

      private

      def add_activity
        enforcement.activities.create!(user: Current.user, **attributes)
      end
    end
  end
end
