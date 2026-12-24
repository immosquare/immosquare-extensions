
module ImmosquareExtensions
  module ApplicationRecord
    ##============================================================##
    ## Reads nested attributes without checking each object on the
    ## way: returns nil as soon as one of them is missing.
    ## user.dig(:user_profile, :user_card_type, :slug)
    ##============================================================##
    def dig(*keys)
      keys.reduce(self) do |obj, key|
        obj.respond_to?(key) ? obj.send(key) : nil
      end
    end
  end
end
