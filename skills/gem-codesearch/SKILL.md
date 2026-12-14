---
name: gem-codesearch
description: Search published Ruby gem source with the gem-codesearch MCP server. Use it to find real examples of an API or coding pattern and assess which gems a rename, deprecation or removal could affect.
---

# Search Ruby gems

## Find potential callers

Start a broad survey with `search` and `summary` enabled. Use an RE2 pattern and escape literal punctuation. For example, to find calls to `File.exists?`, pass these JSON arguments.

```json
{"pattern":"\\bFile\\.exists\\?","summary":true}
```

A frequent pattern such as this one can time out even in summary mode. Then run it once per `file_pattern` prefix, as described below.

Each row gives the release date, `GEMNAME-VERSION`, matching line count and first matching path, sorted by count. Check for a truncation notice before counting. In summary mode the reported total is the number of matching gems. The visible counts cover only the rows returned.

To recover omitted rows, split the search by disjoint `file_pattern` prefixes such as `^a` and `^b`. Include uppercase letters and digits, and subdivide any prefix that still truncates. The server caps output at 200 lines by default, even with a larger `max_lines`. If a query times out, use a longer literal or split alternatives into separate queries. Deduplicate gems across queries. Treat only a successful `no matches` response as an empty result.

## Verify the matches

Repeat the search without `summary`. A leading `^` in `file_pattern` matches the start of `GEMNAME-VERSION/`. For example, `^rack-[0-9]` excludes gems such as `rack-test`.

From `YYYY-MM-DD GEMNAME-VERSION/PATH:MATCHED_LINE`, pass just `GEMNAME-VERSION/PATH` to `read_file`. Follow truncation notices with further inclusive `start_line` and `end_line` ranges. Cite the gem version, path and line numbers. Separate actual callers from definitions, comments, tests and bundled copies.

Use `list_files` on the versioned gem directory to check what is available. Release dates come from gem metadata and may be placeholders. The mirror can lag and covers only the latest indexed release per gem. It keeps packaged Ruby-related files, including native extension sources and templates. A gemspec may be absent from the package. Many gemspecs use the positional form `Gem::Specification.new "name", version do |s|` and never assign `s.name`. Limit conclusions to the files searched.
