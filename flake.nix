{
    outputs = { ... }: {
        templates = {
            cpp = { path = ./nix/templates/cpp; };
            rust = { path = ./nix/templates/rust; };
        };
    };
}
