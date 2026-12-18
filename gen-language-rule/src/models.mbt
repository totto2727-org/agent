///|
#model.serde(decode_only, deny_unknown_fields)
#model.garde
pub(all) struct LanguageConfig {
  #model.garde(length(min="1"))
  id : String
  #model.garde(length(min="1"))
  display_name : String
  #model.garde(length(min="1"))
  skill_name : String
  #model.garde(length(min="1"))
  code_fence : String
  #model.garde(length(min="1"))
  description : String
  #model.garde(length(min="1"))
  intro : String
}

///|
#model.serde(decode_only, deny_unknown_fields)
#model.garde
pub(all) struct LanguagesFile {
  #model.garde(length(min="1"), inner(dive))
  languages : Array[LanguageConfig]
}

///|
#model.serde(decode_only, deny_unknown_fields)
#model.garde
pub(all) struct LanguageSection {
  #model.garde(skip)
  body : String?
  #model.garde(skip)
  example : String?
}

///|
#model.serde(decode_only, deny_unknown_fields)
#model.garde
pub(all) struct SharedRule {
  #model.garde(length(min="1"))
  title : String
  #model.garde(length(min="1"))
  body : String
  #model.garde(skip)
  example : String?
  #model.garde(dive)
  specific : Map[String, LanguageSection]?
}

///|
#model.serde(decode_only, deny_unknown_fields)
#model.garde
pub(all) struct SpecificRule {
  #model.garde(length(min="1"))
  title : String
  #model.garde(length(min="1"))
  body : String
  #model.garde(skip)
  example : String?
}
