[default]
[private]
list:
    just --list

# Build the project, including its checks.
[group('build')]
build:
    gradle build

# Run the project's tests.
[group('build')]
test:
    gradle test

# Remove Gradle build outputs.
[group('build')]
clean:
    gradle clean

# Format all Nix files.
[group('format')]
nixfmt:
    fd --hidden --no-ignore --exclude .git --type f --extension nix . --exec-batch nixfmt

# Format the justfile.
[group('format')]
just-format:
    just --format

# Run all formatters.
[group('format')]
[parallel]
format: nixfmt just-format

[group('lint')]
nixfmt-check:
    fd --hidden --no-ignore --exclude .git --type f --extension nix . --exec-batch nixfmt --check

[group('lint')]
statix:
    statix check .

[group('lint')]
deadnix:
    deadnix --fail .

[group('lint')]
lint: nixfmt-check statix deadnix
