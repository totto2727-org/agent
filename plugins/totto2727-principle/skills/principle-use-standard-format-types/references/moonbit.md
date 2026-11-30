# MoonBit examples

- **File paths:** Use [`moonbitlang/core/path`](https://github.com/moonbitlang/core/tree/main/path) for `Path` values and `Path::join`. A `Path` does not establish that the file exists or is inside an allowed directory.
- **URLs:** Use [`moonbitstack/moonurl`](https://github.com/moonbitstack/moonurl) to parse inputs into `Url` values. Resolve relative references with `Url::resolve`. Set URL components through the library instead of joining strings.
- **Dates and times:** Use [`moonbitstack/moondate`](https://github.com/moonbitstack/moondate) for typed calendar dates and timestamps. Use `Date::new` for calendar fields and the library's parser for timestamp text.
