# ide-nvim

This project is supporting different language: Typescript, Java, Python.

Blink is used for autocompletion. ![Blink](https://cmp.saghen.dev/installation)
---

## Quickstart

## Typescript with ts_ls

https://github.com/typescript-language-server/typescript-language-server

`ts_ls`, aka `typescript-language-server`, is a Language Server Protocol implementation for TypeScript wrapping `tsserver`. Note that `ts_ls` is not `tsserver`.

While `typescript-language-server` will likely eventually be replaced by [tsc](#tsc), the official language server
for TypeScript, `typescript-language-server` may still be useful for features such as es5 support.

`typescript-language-server` depends on `typescript`. Both packages can be installed via `npm`:

```sh
# if you are using `ts_ls` you will need to install a `typescript` version < 7 for now
npm install -g typescript@<version> typescript-language-server
```

To configure typescript language server, add a
[`tsconfig.json`](https://www.typescriptlang.org/docs/handbook/tsconfig-json.html) or
[`jsconfig.json`](https://code.visualstudio.com/docs/languages/jsconfig) to the root of your
project.

Here's an example that disables type checking in JavaScript files.

```json
{
  "compilerOptions": {
    "module": "commonjs",
    "target": "es6",
    "checkJs": false
  },
  "exclude": ["node_modules"]
}
```

If you also have a `deno.json` or a `deno.jsonc` in your project, the `ts_ls` may not start (depending where the
deno.json is)

Use the `:LspTypescriptSourceAction` command to see "whole file" ("source") code-actions such as:

- organize imports
- remove unused code

Use the `:LspTypescriptGoToSourceDefinition` command to navigate to the source definition of a symbol (e.g., jump to the original implementation instead of type definitions).

### Monorepo support

See the monorepo support documentation for [tsc](#tsc)

Snippet to enable the language server:

```lua
vim.lsp.enable('ts_ls')
```

Commands:

- editor.action.showReferences

Default config:

- `cmd`: [../lsp/ts_ls.lua:50](../lsp/ts_ls.lua#L50)
- `commands` :
  ```lua
  {
    ["editor.action.showReferences"] = <function 1>
  }
  ```
- `filetypes` :
  ```lua
  { "javascript", "javascriptreact", "typescript", "typescriptreact" }
  ```
- `handlers` :
  ```lua
  {
    ["_typescript.rename"] = <function 1>
  }
  ```
- `init_options` :
  ```lua
  {
    hostInfo = "neovim"
  }
  ```
- `on_attach`: [../lsp/ts_ls.lua:50](../lsp/ts_ls.lua#L50)
- `root_dir`: [../lsp/ts_ls.lua:50](../lsp/ts_ls.lua#L50)

---

There is a Typescript linter, to enable it in your project follow the instructions on the page: ![eslint](https://typescript-eslint.io/getting-started/)

## Python

1. Install a language server, e.g. [pyright](doc/configs.md#pyright)
   ```bash
   npm i -g pyright
   ```
2. Enable its config in your init.lua ([:help lsp-quickstart](https://neovim.io/doc/user/lsp.html#lsp-quickstart)).
   ```lua
   vim.lsp.enable('pyright')
   ```
3. Ensure your project/workspace contains a root marker as specified in `:help lspconfig-all`.
4. Open a code file in Nvim. LSP will attach and provide diagnostics.
   ```
   nvim main.py
   ```
5. Run `:checkhealth vim.lsp` to see the status or to troubleshoot.

See `:help lspconfig-all` for the full list of server-specific details. For
servers not on your `$PATH` (e.g., `jdtls`, `elixirls`), you must manually set
the `cmd` parameter:

```lua
vim.lsp.config('jdtls', {
  cmd = { '/path/to/jdtls' },
})
```

## Java

## jdtls

https://projects.eclipse.org/projects/eclipse.jdt.ls

Language server for Java.

IMPORTANT: If you want all the features jdtls has to offer, [nvim-jdtls](https://github.com/mfussenegger/nvim-jdtls)
is highly recommended. If all you need is diagnostics, completion, imports, gotos and formatting and some code actions
you can keep reading here.

For manual installation you can download precompiled binaries from the
[official downloads site](http://download.eclipse.org/jdtls/snapshots/?d)
and ensure that the `PATH` variable contains the `bin` directory of the extracted archive.

```lua
  -- init.lua
  vim.lsp.enable('jdtls')
```

You can also pass extra custom jvm arguments with the JDTLS_JVM_ARGS environment variable as a space separated list of arguments,
that will be converted to multiple --jvm-arg=<param> args when passed to the jdtls script. This will allow for example tweaking
the jvm arguments or integration with external tools like lombok:

```sh
export JDTLS_JVM_ARGS="-javaagent:$HOME/.local/share/java/lombok.jar"
```

For automatic installation you can use the following unofficial installers/launchers under your own risk:

- [jdtls-launcher](https://github.com/eruizc-dev/jdtls-launcher) (Includes lombok support by default)
  ```lua
    -- init.lua
    vim.lsp.config('jdtls', { cmd = { 'jdtls' } })
  ```

Snippet to enable the language server:

```lua
vim.lsp.enable('jdtls')
```

Default config:

- `cmd`: [../lsp/jdtls.lua:74](../lsp/jdtls.lua#L74)
- `filetypes` :
  ```lua
  { "java" }
  ```
- `init_options` :
  ```lua
  {}
  ```
- `root_markers` :
  ```lua
  { { "mvnw", "gradlew", "settings.gradle", "settings.gradle.kts", ".git" }, { "build.xml", "pom.xml", "build.gradle", "build.gradle.kts" } }
  ```

---

## Formatters

### Macos

`brew install stylua ruff prettierd prettier google-java-format`

### Arch

`sudo pacman -S stylua ruff prettier`
`yay -S prettierd google-java-format`
