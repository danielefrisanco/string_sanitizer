# StringSanitizer

A robust Ruby gem for cleaning, slugging, and sanitizing user-provided strings for use in databases, URLs, and file systems.

## Installation
Add this line to your application's Gemfile:

```
gem 'string_sanitizer'
```

And then execute:

```
$ bundle install
```

## Usage: Class Methods (Standard)

All core methods are available as class methods on the `StringSanitizer::Cleaner` module:

```
require 'string_sanitizer'

# Example using the class method style
safe_name = StringSanitizer::Cleaner.safe_filename("Report: 2025/Q1 Data\*.csv", '-')
# => "report-2025-q1-data.csv"

```

## Usage: Direct String Extensions (Idiomatic Ruby)

For a cleaner, more idiomatic approach, you can mix the `StringSanitizer::StringExtensions` module into the core `String` class. This allows you to call the sanitation methods directly on any string object.

To enable this feature, add the following code to an initializer file in your application (e.g., `config/initializers/string_sanitizer.rb` in a Rails project, or any file loaded during application startup):

```
require 'string_sanitizer'

# Mix the module into the String class to add methods like #to_safe_filename
class String
  include StringSanitizer::StringExtensions
end

```

Once included, you can use the methods as follows:

| Extension Method | Equivalent Class Method | Example Usage | Output | 
 | ----- | ----- | ----- | ----- | 
| `to_safe_filename` | `Cleaner.safe_filename` | `"My File Name.pdf".to_safe_filename` | `"my_file_name.pdf"` | 
| `to_safe_url_slug` | `Cleaner.safe_url_slug` | `"Product Name!".to_safe_url_slug` | `"product_name"` | 
| `strip_extra_spaces` | `Cleaner.strip_extra_spaces` | `"  a   b  c ".strip_extra_spaces` | `"a b c"` | 
| `titleize_name` | `Cleaner.titleize_name` | `"the big red fox".titleize_name` | `"The Big Red Fox"` | 
| `normalize_quotes` | `Cleaner.normalize_quotes` | `"‘ ’ “ ”".normalize_quotes` | `' ' " "` | 
| `sanitize_html` | `Cleaner.sanitize_html` | `'<h2>Welcome!</h2>'.sanitize_html` | `'Welcome!'` | 
