# TypeScript with Effect

Use the [TypeScript rules](typescript.md) for values already inside the program. When Effect Schema owns the boundary, define the condition in the schema, derive the output type, and use the schema's decoder. Branding a string without a refinement distinguishes names but still accepts blank input. A nonempty-string check alone also accepts whitespace.

Keep the failure channel of the operation distinct from the domain alternatives it returns. A malformed review can fail decoding; a valid request for changes is a successful decode of a rejection variant. Test both through the real decoder rather than supplying pre-branded strings or mocking the schema.
