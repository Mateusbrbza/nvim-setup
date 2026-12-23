return {
  on_attach = function(client)
    client.server_capabilities.hoverProvider = false -- Pyright shows the types
  end,
}
