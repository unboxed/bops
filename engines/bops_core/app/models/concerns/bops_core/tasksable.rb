# frozen_string_literal: true

module BopsCore
  module Tasksable
    def form_for(slug)
      classname = "#{slug.underscore}_form".camelcase

      return nil unless classname.to_sym.in?(constants)

      const_get(classname)
    end

    def templates_prefix
      @templates_prefix ||= name.underscore
    end
  end
end
