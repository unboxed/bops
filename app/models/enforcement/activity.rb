# frozen_string_literal: true

class Enforcement::Activity < ApplicationRecord
  include DateValidateable

  belongs_to :enforcement
  belongs_to :user, optional: true
  has_rich_text :details

  validates :other_category, presence: true, if: -> { category == "other" }
  validates :activity_date, presence: true, date: {on_or_before: :current}

  CATEGORIES = %i[
    site_history
    site_visit
    evidence_gathering
    informal_negotiation
    planning_contravention_notice
    communication
    case_note
    other
  ].freeze

  INVESTIGATION_CATEGORIES = (CATEGORIES - [:site_history]).freeze

  scope :investigations, -> { where(category: INVESTIGATION_CATEGORIES) }

  enum :category, CATEGORIES.index_with(&:to_s)

  def self.investigation_categories
    INVESTIGATION_CATEGORIES
  end
end
