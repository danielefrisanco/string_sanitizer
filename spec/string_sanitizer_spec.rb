# frozen_string_literal: true

RSpec.describe StringSanitizer do
  # Use a nested describe block for the Cleaner class methods
  describe StringSanitizer::Cleaner do
    # Test the core method: safe_url_slug
    describe '.safe_url_slug' do
      # Basic, standard case
      it 'converts a normal sentence into a clean, hyphenated slug' do
        input = 'My Awesome Blog Post Title'
        expected_output = 'my-awesome-blog-post-title'
        expect(StringSanitizer::Cleaner.safe_url_slug(input)).to eq(expected_output)
      end

      # Case with special characters and punctuation
      it 'removes punctuation and complex symbols' do
        input = "What's the #1 reason to use ROR? (Hint: Speed!)"
        expected_output = 'what-s-the-1-reason-to-use-ror-hint-speed'
        expect(StringSanitizer::Cleaner.safe_url_slug(input)).to eq(expected_output)
      end

      # Case with leading/trailing spaces and hyphens
      it 'handles leading/trailing spaces and hyphens correctly' do
        input = '  --  A title with awkward spacing  - - '
        expected_output = 'a-title-with-awkward-spacing'
        expect(StringSanitizer::Cleaner.safe_url_slug(input)).to eq(expected_output)
      end

      # Edge case: empty string
      it 'returns an empty string when given an empty string' do
        expect(StringSanitizer::Cleaner.safe_url_slug('')).to eq('')
      end

      # Edge case: nil input
      it 'returns an empty string when given nil' do
        expect(StringSanitizer::Cleaner.safe_url_slug(nil)).to eq('')
      end
    end
    # Test the core method: strip_extra_spaces
    describe '.strip_extra_spaces' do
      # Basic, standard case
      it 'removes double spaces' do
        input = "  This   string \n has too  much space  \n\n"
        expected_output = 'This string has too much space'
        expect(StringSanitizer::Cleaner.strip_extra_spaces(input)).to eq(expected_output)
      end

      # Edge case: empty string
      it 'returns an empty string when given an empty string' do
        expect(StringSanitizer::Cleaner.strip_extra_spaces('')).to eq('')
      end

      # Edge case: nil input
      it 'returns an empty string when given nil' do
        expect(StringSanitizer::Cleaner.strip_extra_spaces(nil)).to eq('')
      end
    end
    # Test the core method: titleize_name
    describe '.titleize_name' do
      # Basic, standard case
      it 'Capitalize first letter of each word' do
        input = 'john f. kennedy'
        expected_output = 'John F. Kennedy'
        expect(StringSanitizer::Cleaner.titleize_name(input)).to eq(expected_output)
      end

      # Edge case: empty string
      it 'returns an empty string when given an empty string' do
        expect(StringSanitizer::Cleaner.titleize_name('')).to eq('')
      end

      # Edge case: nil input
      it 'returns an empty string when given nil' do
        expect(StringSanitizer::Cleaner.titleize_name(nil)).to eq('')
      end
    end
    # Test the core method: safe_filename
    describe '.safe_filename' do
      # Basic, standard case
      it "Substitute unsafe chars with '_'" do
        input = 'Report: 2025/Q1 Data*.csv'
        expected_output = 'report_2025_q1_data.csv'
        expect(StringSanitizer::Cleaner.safe_filename(input)).to eq(expected_output)
      end
      # Using custom substitution
      it 'Substitute unsafe chars with substitution' do
        input = 'Report: 2025/Q1 Data*.csv'
        expected_output = 'reporta2025aq1adata.csv'
        expect(StringSanitizer::Cleaner.safe_filename(input, 'A')).to eq(expected_output)
      end
      # Using custom unsafe substitution
      it 'Substitute multiple unsafe chars with substitution' do
        input = '\/\\:\*\?"<>\| .csv'
        expected_output = '_.csv'
        expect(StringSanitizer::Cleaner.safe_filename(input, ':')).to eq(expected_output)
      end
      # Using custom unsafe substitution
      it "Substitute unsafe substitution with '_'" do
        input = 'Report: 2025/Q1 Data*.csv'
        expected_output = 'report_2025_q1_data.csv'
        expect(StringSanitizer::Cleaner.safe_filename(input, ':')).to eq(expected_output)
      end
      # Substitution char is already present in the string
      it "Substitute only unsafe with '_'" do
        input = 'Report: 2025/Q1 _*Data.csv'
        expected_output = 'report_2025_q1___data.csv'
        expect(StringSanitizer::Cleaner.safe_filename(input, ':')).to eq(expected_output)
      end
      # Edge case: empty string
      it 'returns an empty string when given an empty string' do
        expect(StringSanitizer::Cleaner.safe_filename('')).to eq('')
      end
      # Edge case: nil input
      it 'returns an empty string when given nil' do
        expect(StringSanitizer::Cleaner.safe_filename(nil)).to eq('')
      end
    end

    # Test the core method: normalize_quotes
    describe '.normalize_quotes' do
      # Basic, standard case
      it 'Substitute Unicode quotes with ASCII quotes' do
        input = '‘ ’ “ ”'
        expected_output = "' ' \" \""
        expect(StringSanitizer::Cleaner.normalize_quotes(input)).to eq(expected_output)
      end
      # Edge case: empty string
      it 'returns an empty string when given an empty string' do
        expect(StringSanitizer::Cleaner.normalize_quotes('')).to eq('')
      end
      # Edge case: nil input
      it 'returns an empty string when given nil' do
        expect(StringSanitizer::Cleaner.normalize_quotes(nil)).to eq('')
      end
    end

    # Test the core method: sanitize_html
    describe '.sanitize_html' do
      # Basic, standard case
      it 'Substitute Unicode quotes with ASCII quotes' do
        input = "<h2>Welcome!</h2><script>alert('XSS!');</script>This is <b>plain</b> text with a <a href='#'>link</a>."
        expected_output = 'Welcome!This is plain text with a link.'
        expect(StringSanitizer::Cleaner.sanitize_html(input)).to eq(expected_output)
      end
      # Edge case: empty string
      it 'returns an empty string when given an empty string' do
        expect(StringSanitizer::Cleaner.sanitize_html('')).to eq('')
      end
      # Edge case: nil input
      it 'returns an empty string when given nil' do
        expect(StringSanitizer::Cleaner.sanitize_html(nil)).to eq('')
      end
    end
  end
end