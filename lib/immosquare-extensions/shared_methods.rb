require "json"

module ImmosquareExtensions
  module SharedMethods
    private

    ##============================================================##
    ## Helper method to convert value based on its type
    ##============================================================##
    def json_representation(value, align, indent_size, indent)
      case value
      when Hash, Array
        dump_beautify_json(value, align, indent_size, indent + indent_size)
      when String
        JSON.generate(value)
      when NilClass
        "null"
      when Numeric, TrueClass, FalseClass
        value.to_s
      else
        JSON.generate(value.to_s)
      end
    end

    ##============================================================##
    ## Options shared by Array#to_beautiful_json and
    ## Hash#to_beautiful_json. An invalid option falls back to its
    ## default instead of raising.
    ##============================================================##
    def beautify_json_with_options(options)
      align       = [true, false].include?(options[:align]) ? options[:align] : true
      indent_size = options[:indent_size].to_i.between?(1, 10) ? options[:indent_size] : 2
      dump_beautify_json(self, align, indent_size)
    end

    ##============================================================##
    ## Helper method to recursively convert a hash or an array to
    ## a beautifully formatted JSON string.
    ##
    ## It takes into consideration the alignment of key-value pairs
    ## and the indentation for nested structures.
    ##
    ## Usage:
    ## dump_beautify_json(input_hash, align, indent_size, indent)
    ##============================================================##
    def dump_beautify_json(hash, align, indent_size, indent = 0)
      space = " "

      if hash.is_a?(Hash)
        return "{}" if hash.empty?

        if hash.size == 1 && indent > 0
          key, value = hash.first
          if !value.is_a?(Array)
            value_str = json_representation(value, align, indent_size, indent)
            return "{#{JSON.generate(key.to_s)}: #{value_str}}"
          end
        end

        json_keys      = hash.keys.map {|key| JSON.generate(key.to_s) }
        max_key_length = align ? json_keys.map(&:length).max : 0

        json_parts = json_keys.zip(hash.values).map do |json_key, value|
          value_str = json_representation(value, align, indent_size, indent)
          spacing   =
            if value.is_a?(Hash)
              space
            else
              align ? space * (max_key_length - json_key.length + 1) : space
            end
          "#{space * (indent + indent_size)}#{json_key}:#{spacing}#{value_str}"
        end

        "{\n#{json_parts.join(",\n")}\n#{space * indent}}"
      elsif hash.is_a?(Array)
        return "[]" if hash.empty?

        if hash.length == 1 && !hash.first.is_a?(Hash)
          value_str = json_representation(hash.first, align, indent_size, indent)
          return "[#{value_str}]"
        end

        array_parts = hash.map do |value|
          "#{space * (indent + indent_size)}#{json_representation(value, align, indent_size, indent)}"
        end
        "[\n#{array_parts.join(",\n")}\n#{space * indent}]"
      end
    end
  end
end
