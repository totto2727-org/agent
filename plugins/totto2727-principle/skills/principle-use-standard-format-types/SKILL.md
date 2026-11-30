---
name: principle-use-standard-format-types
description: Use when validating, storing, or composing URLs, paths, dates, or other well-known formats.
---

# Use standard format types

- Use a standard-library or established library parser and value type for a well-known format. Do not reimplement the format's validation rules.
- Parse raw strings and numbers at input boundaries. Pass the typed value through internal APIs and state. Serialize it only at output boundaries.
- Validate identifier-specific constraints in a domain type's constructor, not at each use site.
- Build and compare URL paths and file paths with the library's typed values and component, resolution, or join APIs. Do not assemble or match paths by concatenating strings, inserting a literal slash between segments, or splitting on it.

[MoonBit examples](references/moonbit.md)
