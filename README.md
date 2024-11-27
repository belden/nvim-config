Simple nvim golang IDE

# Goals

"There's more under the hood." Nothing opionated or "in your face", but there's more when you need it.

* Learn how to create a golang IDE in nvim
* Integrate with lsp, dap, git, tests
* Be light-weight and try to be unopinionated
* Try to keep default keybindings from 3rd-party projects as much as possible

# Cheat Sheet

Note: `<leader>` is set to `\` by default.

## Code navigation

Find files by name, or find code by grep, by using

    \ff - Find file by name
    \gg - Live git-grep

Check your git status via

    \gs - Git status

As you're looking at code, you may want to know more about something under your cursor. Use

    C-] - Follow thing at point
    C-o - Go backwards one step in the tagstack
    C-i - Go forwards one step in the tagstack
    K - Peek at thing at point

To navigate to definitions or references, use

    \gd - Go to definition of thing at point
    \gr - Find references to thing at point
    
You may rename something using

    \rn - Rename thing at point

| Keystroke | Mnemonic | Area | Description | Is Default binding |
| --------- | -------- | ---- | ----------- | ------------------ |
| `<leader> g s` | (g)it (s)tatus | git | Runs `:Neogit` to launch a Git tool | ❌ |
| `C-]` | ??? | code inspection | Follow thing at point | ✅ |
| `C-o` | (o)ut-level | code inspection | Go backwards one step in the tagstack | ✅ |
| `C-i` | (i)n-level | code inspection | Go forwards one step in the tagstack | ✅ |
| `K` | ??? | code inspection | Peek at thing at point | ✅ |
| `<leader> g d` | (g)oto (d)efinition | code navigation | Go to definition of thing at point | ❌ |
| `<leader> g r` | (g)rep (r)eferences | code navigation | Find references to thing at point | ❌ |
| `<leader> r n` | (r)ename | code refactoring | Rename thing at point | ❌ |
| `<leader> f f` | (f)ind (f)ile | file navigation | Find file by name | ❌ |
| `<leader> g g` | (g)rep (g)oto | file navigation | Live git-grep | ❌ |

## Debugging Code

Starting a debug session without any breakpoints is generally not very useful. The `<F9>` keybinding tries to "do the right thing" by setting a breakpoint on your current line, then launching the debugger. The oppopsite keystroke, `<Shift-F9>`, will stop the current debug session; but it does not clear any breakpoints.

Start your debug session by pressing

    F9

Then use the following keybindings to control the debugger:

    F10 - Step Over
    F11 - Step In
    F12 - Step Out

| Keystroke | Mnemonic | Area | Description | Is Default binding |
| --------- | -------- | ---- | ----------- | ------------------ |
| `<leader> b b` | (bb)reakpoint toggle | debugging | Sets a breakpoint at the current line | ❌ |
| `<leader> b D` | (b)reakpoint (D)elete | debugging | Deletes all breakpoints | ❌ |
| `<leader> d u` | (d)ebug (u)i | debugging | Toggle the debug ui on and off | ❌ |
| `<F9>` | ??? | debugging | Starts a debug session | ❌ |
| `<Shift-F9>` | Opposite of `<F9>` | debugging | Stops current debug session | ❌ |
| `<F5>` | ??? | debugging | Continue | ❌ |
| `<F10>` | ??? | debugging | Step Over | ✅ |
| `<F11>` | ??? | debugging | Step In | ✅ |
| `<F12>` | ??? | debugging | Step Out | ✅ |
| `<leader> b b` | (b)reakpoint (b)reak | debugging | Toggle breakpoint | ❌ |
| `<leader> b D` | (b)reakpoint (D)elete | debugging | Delete all breakpoints | ❌ |

## Running Tests

You need to be in a "proper" `*_test.go` file. If you're looking at a Ginkgo test, find the thing that runs it; the stuff that looks like

    _ = Describe("MyThing", func() {
        It("should do something", func() {
            // ...
        })
    })

are not considered testable by whatever plugin we're using.

| Keystroke | Mnemonic | Area | Description | Is Default binding |
| --------- | -------- | ---- | ----------- | ------------------ |
| `<leader> t n` | (t)est (n)earest | testing | Run "nearest" test | ❌ |
| `<leader> t f` | (t)est this (f)ile | testing | Run all tests in this file | ❌ |
| `<leader> t A` | (t)est (A)LL | testing | Run ENTIRE test suite | ❌ |
| `<leader> t l` | (t)est (l)ast | testing | Run last test | ❌ |
