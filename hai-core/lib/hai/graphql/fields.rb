# frozen_string_literal: true

module Hai
  module GraphQL
    module Fields
      def self.included(base)
        base.extend(ClassMethods)
      end

      module ClassMethods
        def hai_fields
          @hai_fields ||= []
        end

        def hai_field(name, type, **options)
          hai_fields << [name.to_s, type, options]
          name
        end

        alias_method :graphql_field, :hai_field
      end
    end
  end

  ActiveSupport.on_load(:active_record) do
    ActiveRecord::Base.extend(Hai::GraphQL::Fields::ClassMethods)
  end
end
