-- venommono — monochrome base + a two-tier venom red.
-- Base palette/mapping: lua/lib/monochrome_base.lua (shared with `puremono`).
--
-- TIER 1 `red` (#ff4a42) — types/classes/namespaces (incl. Rust traits via LSP),
--   constructors, and bracket/special punctuation. The bright structural accent.
-- TIER 2 `red_kw` (#c8453f) — keywords and @function.builtin. Same hue, dropped in
--   luminance so declaration lines don't turn into a wall of bright red. Keywords
--   are among the most frequent tokens in most code, which is why they get the
--   quieter tier rather than tier 1.
--
-- Everything else stays gray. Function NAMES stay gray; @punctuation.delimiter
-- stays gray on purpose — that's where `.` and `::` accessors live.
-- Pure version = the `puremono` theme.

local M = require('lib.monochrome_base')()
local red = '#ff4a42' -- tier 1: structure   5.63:1 on #121212
local red_kw = '#c8453f' -- tier 2: keywords   3.37:1 on #121212

local ts = M.polish_hl.treesitter
local sx = M.polish_hl.syntax

-- TIER 1 — types / classes / namespaces / constructors -----------------------
for _, g in ipairs({
  '@type',
  '@type.definition',
  '@type.builtin', -- i32/String etc; drop this line for gray primitives
  '@constructor', -- Foo { .. }, Some(..), Ok(..)
  '@module', -- namespace names: Foo in Foo::bar()
  '@namespace',
  -- LSP semantic tokens (rust-analyzer): traits/structs/enums/classes
  '@lsp.type.class',
  '@lsp.type.struct',
  '@lsp.type.interface', -- traits
  '@lsp.type.enum',
  '@lsp.type.type',
  '@lsp.type.typeAlias',
  '@lsp.type.builtinType',
}) do
  ts[g] = { fg = red }
end

-- TIER 1 — punctuation --------------------------------------------------------
ts['@punctuation.bracket'] = { fg = red } -- {} [] ()
ts['@punctuation.special'] = { fg = red } -- ${}, #[ ] interpolation

-- TIER 2 — keywords -----------------------------------------------------------
for _, g in ipairs({
  '@keyword',
  '@keyword.function', -- the `fn`/`function`/`def` keyword only, not the name
  '@keyword.operator',
  '@keyword.return',
  '@keyword.conditional',
  '@keyword.conditional.ternary',
  '@keyword.repeat',
  '@keyword.exception',
  '@keyword.storage',
  '@conditional',
  '@repeat',
  '@exception',
  '@function.builtin',
  '@lsp.type.keyword',
  '@lsp.type.lifetime',
}) do
  ts[g] = { fg = red_kw }
end
-- NOTE: @keyword.import / @include stay gray (gray7) — imports read as structure,
-- not control flow, and reddening them lights up the whole top of every file.

-- non-treesitter / vim-syntax fallbacks (and LSP link targets) ----------------
sx.Type = { fg = red }
sx.Structure = { fg = red }
sx.Special = { fg = red }
sx.Statement = { fg = red_kw }
sx.Keyword = { fg = red_kw }
sx.Conditional = { fg = red_kw }
sx.Repeat = { fg = red_kw }
sx.PreProc = { fg = red_kw }

M.colors = nil
M = require('base46').override_theme(M, 'venommono')
return M
