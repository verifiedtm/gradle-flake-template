# Gradle flake template

A Nix development shell with Gradle, a JDK, jdt-language-server, and Just.
Includes nixfmt, Statix, deadnix, and fd for repository tooling.

## Copy the template

```sh
git clone https://github.com/verifiedtm/gradle-flake-template.git my-project
cd my-project
rm -rf .git
git init
git add .
git commit -m "Initialize project from Gradle flake template"
```

## Development

```sh
nix develop
gradle init        # Create a Gradle project
just build         # Build and run checks
just test          # Run tests
just clean         # Remove build outputs
just format        # Format Nix files and the justfile
just lint          # Check Nix formatting and run Statix and deadnix
```

The shell uses JDK 17, configures Gradle to use it, and sets `JAVA_HOME` to match.
Set `jdkVersion` in `flake.nix` to change the JDK.
The Java language server is available as `jdtls` for editor integration.
Java formatting and linting can be configured in your Gradle project.

Nix requires the `nix-command` and `flakes` experimental features.
For direnv integration, create an `.envrc` containing `use flake` and run
`direnv allow`.
