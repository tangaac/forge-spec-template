// Move the chosen language pack's scaffold to the project root and drop the rest.
let lang = variable::get("language");

let entries = if lang == "python" {
    [".python-version", "pyproject.toml", "src", "tests"]
} else if lang == "typescript" {
    ["biome.json", "package.json", "tsconfig.json", "src", "tests"]
} else if lang == "go" {
    ["core.go", "core_test.go", "go.mod"]
} else if lang == "rust" {
    ["Cargo.toml", "clippy.toml", "crates", "apps", "deny.toml", "rust-toolchain.toml", "rustfmt.toml"]
} else {
    abort(`unknown language pack: ${lang}`);
};

for e in entries {
    file::rename(`langs/${lang}/${e}`, e);
}

file::delete("langs");
