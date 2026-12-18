///|
test "SharedRule decodes and validates with totto2727/model" {
  let yaml =
    #|title: Example rule
    #|body: Shared body
    #|specific:
    #|  moonbit:
    #|    body: MoonBit note
    #|    example: let x = 1
  let rule : SharedRule = decode_and_validate(yaml, "example.yaml")
  assert_eq(rule.title, "Example rule")
  assert_eq(rule.body, "Shared body")
  guard rule.specific is Some(specific) else { fail("expected specific map") }
  guard specific.get("moonbit") is Some(section) else {
    fail("expected moonbit section")
  }
  assert_eq(section.body, Some("MoonBit note"))
  assert_eq(section.example, Some("let x = 1"))
}

///|
test "SharedRule rejects unknown fields via deny_unknown_fields" {
  let yaml =
    #|title: Example rule
    #|body: Shared body
    #|unknown_key: oops
  let result : Result[SharedRule, Error] = try {
    let parsed : SharedRule = decode_and_validate(yaml, "bad.yaml")
    Ok(parsed)
  } catch {
    e => Err(e)
  }
  assert_true(result is Err(_))
}

///|
test "SharedRule rejects empty title via garde length rule" {
  let yaml =
    #|title: ""
    #|body: Shared body
  let result : Result[SharedRule, Error] = try {
    let parsed : SharedRule = decode_and_validate(yaml, "empty.yaml")
    Ok(parsed)
  } catch {
    e => Err(e)
  }
  assert_true(result is Err(_))
}

///|
test "render_skill renders shared body, specific body, and specific example" {
  let lang : LanguageConfig = {
    id: "moonbit",
    display_name: "MoonBit",
    skill_name: "moonbit-rules",
    code_fence: "moonbit",
    description: "MoonBit rules description",
    intro: "MoonBit intro",
  }
  let shared : SharedRule = {
    title: "Boundary validation",
    body: "Validate at boundaries.",
    example: None,
    specific: Some({
      "moonbit": { body: Some("Use model."), example: Some("let x = 1"), },
    }),
  }
  let rendered = render_skill(lang, [shared], [])
  assert_true(rendered.contains("### Boundary validation"))
  assert_true(rendered.contains("Validate at boundaries."))
  assert_true(rendered.contains("Use model."))
  assert_true(rendered.contains("```moonbit\nlet x = 1\n```"))
  assert_true(!rendered.contains("## MoonBit-specific rules"))
}
