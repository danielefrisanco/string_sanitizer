# frozen_string_literal: true

require_relative "string_sanitizer/version"
require_relative "string_sanitizer/cleaner"
# NEW: Load the extensions file
require_relative "string_sanitizer/extensions" 

module StringSanitizer
  class Error < StandardError; end
end