# immosquare-extensions

Ruby gem providing utility extensions for core classes (String, Hash, Array, File) and Rails ApplicationRecord.

## Commands

```bash
bundle install        # Install dependencies
bundle exec rspec     # Run tests
```

## Structure

| File                    | Class        | Methods                                                                |
| ----------------------- | ------------ | ---------------------------------------------------------------------- |
| `string.rb`             | String       | `to_boolean`, `titleize_place`*, `titleize_name`*                      |
| `hash.rb`               | Hash         | `without`, `depth`, `sort_by_key`, `flatten_hash`, `to_beautiful_json` |
| `array.rb`              | Array        | `mean`, `to_beautiful_json`                                            |
| `file.rb`               | File         | `normalize_last_line`                                                  |
| `application_record.rb` | ActiveRecord | `dig` (nested attribute access)                                        |

*`titleize_place` and `titleize_name` require ActiveSupport

**Other files:**
- `shared_methods.rb` - Internal JSON helpers shared by Hash and Array (`beautify_json_with_options`, `dump_beautify_json`, `json_representation`)
- `railtie.rb` - Auto-loads ApplicationRecord extensions in Rails

## External dependencies

- `File.normalize_last_line` shells out to the `uchardet` CLI binary for encoding detection. Install via `brew install uchardet` (or distro equivalent).
