local rules = { lint = { unknownAtRules = "ignore" } } -- Tailwind has its own, like @apply

return {
  settings = { css = rules, scss = rules, less = rules },
}
