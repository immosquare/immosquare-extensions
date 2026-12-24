require "rails"

module ImmosquareExtensions
  class Railtie < Rails::Railtie

    initializer("immosquare_extensions.active_record") do
      ActiveSupport.on_load(:active_record) do
        ##============================================================##
        ## Adds the gem's methods to ActiveRecord::Base
        ##============================================================##
        ActiveRecord::Base.include(ImmosquareExtensions::ApplicationRecord)
      end
    end

  end
end
