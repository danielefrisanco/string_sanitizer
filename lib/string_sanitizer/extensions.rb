# frozen_string_literal: true

module StringSanitizer
  module StringExtensions
    # Delegates the instance method call to the class method in Cleaner.
    # 'self' here refers to the string instance (e.g., "my file.txt").

    def to_safe_filename(substitute = '_')
      StringSanitizer::Cleaner.safe_filename(self, substitute)
    end

    def to_safe_url_slug
      StringSanitizer::Cleaner.safe_url_slug(self)
    end

    def strip_extra_spaces
      StringSanitizer::Cleaner.strip_extra_spaces(self)
    end

    def titleize_name
      StringSanitizer::Cleaner.titleize_name(self)
    end

    def normalize_quotes
      StringSanitizer::Cleaner.normalize_quotes(self)
    end

    def sanitize_html
      StringSanitizer::Cleaner.sanitize_html(self)
    end
  end
end

# # Application initialization code (not part of your gem)

# require 'string_sanitizer' # Loads your class methods

# # Extend the String class with the methods from your gem
# class String
#   include StringSanitizer::StringExtensions
# end