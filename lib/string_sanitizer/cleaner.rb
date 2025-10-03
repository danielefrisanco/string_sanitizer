# frozen_string_literal: true

module StringSanitizer
  # This class holds all the static (class) methods for cleaning and
  # sanitizing strings.
  class Cleaner
    # Converts a string into a URL-friendly slug.
    # e.g., "My Awesome Blog Post!" -> "my-awesome-blog-post"
    #
    # @param [String] str The input string to slugify.
    # @return [String] The cleaned, URL-safe slug.
    def self.safe_url_slug(str)
      return '' if str.nil?

      # 1. Convert to lowercase
      slug = str.downcase

      # 2. Replace non-alphanumeric characters (except spaces and hyphens) with a hyphen
      #    Also handles replacing spaces with a hyphen
      slug = slug.gsub(/[^a-z0-9\s-]+/, '-').strip

      # 3. Replace one or more hyphens/spaces with a single hyphen
      slug = slug.gsub(/[\s-]+/, '-')

      # 4. Remove leading/trailing hyphens
      slug.delete_prefix('-').delete_suffix('-')
    end

    # This is a small but powerful method to enforce clean, single-space formatting.
    # Replace multiple consecutive spaces (including tabs and newlines, if you want to be thorough) with a single space,
    # and then strip any leading or trailing spaces from the entire string.
    # e.g., "  This   string \n has too  much space  " -> "This string has too much space"
    #
    # @param [String] str The input string to strip.
    # @return [String] The string without extra spaces.
    def self.strip_extra_spaces(str)
      return '' if str.nil?

      str.gsub(/[\s-]+/, ' ').strip
    end

    # Useful for standardizing user-submitted names, titles, or proper nouns.
    # Capitalize the first letter of every word in a string, ensuring the rest of the letters are lowercase.
    # This creates "Title Case."
    # e.g., "john f. kennedy" -> "John F. Kennedy"
    #
    # @param [String] str The input string to titleize.
    # @return [String] The string with words in capital letters.
    def self.titleize_name(str)
      return '' if str.nil?

      str.downcase.gsub(/\b(?<!['’`])[a-z]/) { $&.capitalize }
    end

    # Creates a file-system-safe name by replacing reserved characters and spaces with a substitute.
    # 
    # This method implements a multi-step cleanup:
    # 1. Replaces illegal characters (/, \, :, *, ?, ", <, >, |) and one or more spaces with the provided substitute.
    # 2. Ensures the substitute itself is safe, defaulting to an underscore ('_') if necessary.
    # 3. Removes leading/trailing whitespace from the resulting string.
    # 4. Cleans up patterns where the substitute character is directly adjacent to a dot (e.g., 'file_.txt' or 'file._txt'),
    #    replacing the pattern with a single dot, EXCEPT when the pattern begins the string.
    #
    # Note: This implementation does NOT automatically preserve the file extension.
    #
    # @param [String] str The input string.
    # @param [String] substitute ("_") The character used to replace illegal characters. Optional.
    # @return [String] The string safe for filename.
    def self.safe_filename(str, substitute = '_')
      return '' if str.nil?

      regex = /[\/\\:\*\?"<>\|\s]+/

      substitute = substitute.gsub(regex, '_').strip
      escaped_substitute = Regexp.escape(substitute)
      str.delete_suffix(' ').gsub(regex, substitute).gsub(/(?<!\A)#{escaped_substitute}\.|\.#{escaped_substitute}/, '.').downcase
    end

    # Convert "smart quotes" (typographical quotation marks like ‘ ’ “ ”) into their standard ASCII equivalents (' and ").
    # Smart quotes can break APIs, command-line tools, and cross-platform text processing because they are non-standard characters.
    # @param [String] str The input string.
    # @return [String] The string with Unicode chars' quotes converted to ASCII chars' quotes.
    def self.normalize_quotes(str)
      return '' if str.nil?

      str.gsub(/[‘’]/, "'").gsub(/[“”]/,'"')
    end

    # If your application ever handles user input that contains basic formatting or potentially malicious HTML/scripts, a simple sanitizer is invaluable.
    # Remove all HTML tags from a string, leaving only the plain text content.
    # The regex /<\/?[^>]*>/ targets:
    # 1. < or </ (start or end of a tag)
    # 2. followed by ? (optional),
    # 3. followed by any characters that are NOT a closing > (0 or more times)
    # 4. followed by the closing >
    # It replaces all matches with an empty string ("").
    # @param [String] str The input string.
    # @return [String] The string without tags.
    def self.sanitize_html(str)
      # A robust solution should ideally handle escaped tags and other edge cases,
      # but for a basic version, this is effective.
      return '' if str.nil?

      script_removed = str.gsub(/<script\b[^>]*>.*?<\/script>/im, '')
      script_removed.gsub(/<\/?[^>]*>/, '')
    end
  end
end
