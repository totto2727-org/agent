///|
#derive(Debug)
suberror GeneratorError {
  GeneratorError(String)
}

///|
async fn read_yaml_files(dir : @path.Path) -> Array[String] {
  let dir_str = dir.to_string()
  if !@fs.exists(dir_str) {
    return []
  }
  let files = @fs.readdir(dir_str).filter(name => {
    name.has_suffix(".yaml") || name.has_suffix(".yml")
  })
  files.sort_by((a, b) => a.lexical_compare(b))
  files
}

///|
fn[T : @json.FromJson + @garde.Validate] decode_and_validate(
  content : String,
  path : String,
) -> T raise {
  let parsed : T = @moonyaml.loads_as(content[:])
  match @garde.validate(parsed) {
    Ok(_) => parsed
    Err(report) => {
      let details = report
        .violations()
        .map(v => "\{Show::to_string(v.path)}: \{v.message}")
        .join(", ")
      raise GeneratorError("Validation failed in \{path}: \{details}")
    }
  }
}

///|
async fn load_languages(source_dir : @path.Path) -> Array[LanguageConfig] {
  let path = source_dir.join("languages.yaml").to_string()
  let content = @fs.read_file(path).text()
  let parsed : LanguagesFile = decode_and_validate(content, path)
  parsed.languages
}

///|
fn validate_shared_rule(
  rule : SharedRule,
  path : String,
  languages : Array[LanguageConfig],
  valid_ids : Set[String],
) -> Unit raise {
  if rule.specific is Some(specific) {
    match specific.keys().find_first(key => !valid_ids.contains(key)) {
      Some(key) =>
        raise GeneratorError(
          "Shared rule \{path} has unknown language key in specific: \{key}",
        )
      None => ()
    }
  }
  let has_shared_example = match rule.example {
    Some(example) => !example.trim().is_empty()
    None => false
  }
  let missing_lang = languages
    .iter()
    .find_first(lang => {
      let has_specific = match rule.specific {
        Some(specific) =>
          match specific.get(lang.id) {
            Some(section) => {
              let has_body = match section.body {
                Some(body) => !body.trim().is_empty()
                None => false
              }
              let has_example = match section.example {
                Some(example) => !example.trim().is_empty()
                None => false
              }
              has_body || has_example
            }
            None => false
          }
        None => false
      }
      !(has_shared_example || has_specific)
    })
  match missing_lang {
    Some(lang) =>
      raise GeneratorError(
        "Shared rule \{path} is missing a shared example or specific section for language: \{lang.id}",
      )
    None => ()
  }
}

///|
async fn load_shared_rules(
  source_dir : @path.Path,
  languages : Array[LanguageConfig],
) -> Array[SharedRule] {
  let share_dir = source_dir.join("share")
  let files = read_yaml_files(share_dir)
  let valid_ids = Set::from_array(languages.map(lang => lang.id))
  @async.all(
    files.map(file => {
      async fn() {
        let path = share_dir.join(file).to_string()
        let content = @fs.read_file(path).text()
        let rule : SharedRule = decode_and_validate(content, path)
        validate_shared_rule(rule, path, languages, valid_ids)
        rule
      }
    }),
  )
}

///|
async fn load_specific_rules(
  source_dir : @path.Path,
  lang_id : String,
) -> Array[SpecificRule] {
  let dir = source_dir.join("specific").join(lang_id)
  let files = read_yaml_files(dir)
  @async.all(
    files.map(file => {
      async fn() {
        let path = dir.join(file).to_string()
        let content = @fs.read_file(path).text()
        let rule : SpecificRule = decode_and_validate(content, path)
        rule
      }
    }),
  )
}

///|
fn fenced_code_lines(code_fence : String, example : String?) -> Array[String] {
  match example {
    Some(raw) => {
      let code = raw.trim().to_owned()
      if code.is_empty() {
        []
      } else {
        ["", "```\{code_fence}", code, "```"]
      }
    }
    None => []
  }
}

///|
fn render_shared_rule(
  lang : LanguageConfig,
  rule : SharedRule,
) -> Array[String] {
  let specific_lines = match rule.specific {
    Some(specific) =>
      match specific.get(lang.id) {
        Some(section) => {
          let body_lines = match section.body {
            Some(body) => {
              let text = body.trim().to_owned()
              if text.is_empty() {
                []
              } else {
                ["", text]
              }
            }
            None => []
          }
          [..body_lines, ..fenced_code_lines(lang.code_fence, section.example)]
        }
        None => []
      }
    None => []
  }
  [
    "",
    "### \{rule.title.trim().to_owned()}",
    "",
    rule.body.trim().to_owned(),
    ..fenced_code_lines(lang.code_fence, rule.example),
    ..specific_lines,
  ]
}

///|
fn render_specific_rule(
  lang : LanguageConfig,
  rule : SpecificRule,
) -> Array[String] {
  [
    "",
    "### \{rule.title.trim().to_owned()}",
    "",
    rule.body.trim().to_owned(),
    ..fenced_code_lines(lang.code_fence, rule.example),
  ]
}

///|
fn render_skill(
  lang : LanguageConfig,
  shared_rules : Array[SharedRule],
  specific_rules : Array[SpecificRule],
) -> String {
  let header = [
    "---",
    "name: \{lang.skill_name}",
    "description: \{lang.description.trim().to_owned()}",
    "---",
    "",
    "<!-- Generated by `moon -C gen-language-rule run src -- generate --root ..`. Do not edit directly. -->",
    "",
    "# \{lang.display_name} rules",
    "",
    lang.intro.trim().to_owned(),
    "",
    "## Shared rules",
  ]
  let shared_lines = shared_rules
    .map(rule => render_shared_rule(lang, rule))
    .flatten()
  let specific_lines = if specific_rules.is_empty() {
    []
  } else {
    [
      "",
      "## \{lang.display_name}-specific rules",
      ..specific_rules.map(rule => render_specific_rule(lang, rule)).flatten(),
    ]
  }
  let parts = [..header, ..shared_lines, ..specific_lines]
  parts.join("\n") + "\n"
}

///|
fn target_skill_dir(root : @path.Path, skill_name : String) -> @path.Path {
  root
  .join("plugins")
  .join("totto2727-knowledge")
  .join("skills")
  .join(skill_name)
}

///|
async fn run_generate(root : @path.Path) -> Unit {
  let source_dir = root.join("gen-language-rule")
  let languages = load_languages(source_dir)
  let shared = load_shared_rules(source_dir, languages)
  let generated_paths = @async.all(
    languages.map(lang => {
      async fn() {
        let specific = load_specific_rules(source_dir, lang.id)
        let rendered = render_skill(lang, shared, specific)
        let dir = target_skill_dir(root, lang.skill_name)
        @fs.mkdir(dir.to_string(), recursive=true, allow_exist=true)
        let output_path = dir.join("SKILL.md").to_string()
        @fs.write_file(output_path, rendered, create_mode=CreateOrTruncate)
        output_path
      }
    }),
  )
  generated_paths.each(path => println("Generated \{path}"))
}

///|
async fn run_check(root : @path.Path) -> Unit {
  let source_dir = root.join("gen-language-rule")
  let languages = load_languages(source_dir)
  let shared = load_shared_rules(source_dir, languages)
  let results = @async.all(
    languages.map(lang => {
      async fn() {
        let specific = load_specific_rules(source_dir, lang.id)
        let expected = render_skill(lang, shared, specific)
        let output_path = target_skill_dir(root, lang.skill_name)
          .join("SKILL.md")
          .to_string()
        if !@fs.exists(output_path) {
          Some("\{output_path} (missing)")
        } else {
          let actual = @fs.read_file(output_path).text()
          if actual != expected {
            Some("\{output_path} (out of date)")
          } else {
            None
          }
        }
      }
    }),
  )
  let stale = results.filter_map(item => item)
  guard stale.is_empty() else {
    let list = stale.join(", ")
    raise GeneratorError(
      "Generated language rule skills are out of date: \{list}. Run `moon -C gen-language-rule run src -- generate --root ..`.",
    )
  }
  println(
    "All \{languages.length()} generated language rule skills are up to date.",
  )
}

///|
fn cli() -> @admiral.CliApp {
  let root_opt = @admiral.string(
    "root",
    description="Repository root directory.",
  )
  @admiral.CliApp::CliApp(
    name="gen-language-rule",
    description="Generate language-specific SKILL.md files from YAML rule sources.",
    commands=[
      @admiral.CommandDef::CommandDef(
        name="generate",
        description="Generate plugins/totto2727-knowledge/skills/<lang>-rules/SKILL.md files.",
        options=[root_opt],
        run=Some(ctx => {
          let root = @path.Path(ctx.get_string(root_opt).unwrap_or("."))
          run_generate(root)
        }),
      ),
      @admiral.CommandDef::CommandDef(
        name="check",
        description="Verify generated language rule SKILL.md files match YAML sources.",
        options=[root_opt],
        run=Some(ctx => {
          let root = @path.Path(ctx.get_string(root_opt).unwrap_or("."))
          run_check(root)
        }),
      ),
    ],
  )
}

///|
async fn main {
  cli().run() catch {
    GeneratorError(message) => {
      println(message)
      @sys.exit(1)
    }
    other => {
      @debug.debug(other)
      @sys.exit(1)
    }
  }
}
