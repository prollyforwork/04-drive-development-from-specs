# Catalog formatting specification

Implement two functions in `implementation.py`:

- `slugify(text)` returns lowercase words joined by one hyphen. Strip leading
  and trailing whitespace, replace every run of non-alphanumeric characters
  with one hyphen, and preserve Unicode letters and numbers.
- `summarize(items)` returns the item names joined by `, ` in input order. An
  empty collection returns the empty string.
