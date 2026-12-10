return {
    -- basedpyright provides richer hover (types, docstrings); ruff's would duplicate it
    on_attach = function(client)
        client.server_capabilities.hoverProvider = false
    end,
}
