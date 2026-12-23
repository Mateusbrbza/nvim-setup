local language = {
  preferences = {
    importModuleSpecifier = "relative",
    importModuleSpecifierEnding = "auto",
    quoteStyle = "auto",
  },
  inlayHints = {
    includeInlayParameterNameHints = "all",
    includeInlayParameterNameHintsWhenArgumentMatchesName = false,
    includeInlayFunctionParameterTypeHints = true,
    includeInlayVariableTypeHints = true,
    includeInlayPropertyDeclarationTypeHints = true,
    includeInlayEnumMemberValueHints = true,
  },
}

return {
  settings = {
    typescript = language,
    javascript = language,
    diagnostics = { ignoredCodes = { 2307 } }, -- Cannot find module
  },
}
