local function schema(name, files)
  return { url = "https://www.schemastore.org/" .. name .. ".json", fileMatch = files }
end

return {
  settings = {
    json = {
      validate = { enable = true },
      schemas = {
        schema("package", { "package.json" }),
        schema("tsconfig", { "tsconfig.json", "tsconfig.*.json" }),
        schema("jsconfig", { "jsconfig.json" }),
        schema("eslintrc", { ".eslintrc", ".eslintrc.json" }),
        schema("prettierrc", { ".prettierrc", ".prettierrc.json" }),
      },
    },
  },
}
