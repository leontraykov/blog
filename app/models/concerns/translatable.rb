module Translatable
  extend ActiveSupport::Concern

  included do
    def self.translates(*attributes)
      attributes.each do |attribute|
        define_method(attribute) do
          public_send("#{attribute}_#{I18n.locale}") ||
            public_send("#{attribute}_en")
        end
      end
    end
  end
end
