-- monochrome_base — shared base for the `puremono` and `venommono` themes.
-- Derived from kdheepak/monochrome.nvim (Default style), re-toned for legibility
-- without giving up the dark mood.
--
-- The ramp has a FLOOR: `gray3` (#5e5e5e). Nothing dimmer than the floor is ever
-- used for text; gray1/gray2 sit below it and are surfaces only (fills, lines).
-- The floor is 2.89:1 against bg — deliberately under the WCAG AA 4.5:1 bar,
-- chosen by eye over a brighter ramp that flattened the hierarchy. It is still a
-- meaningful lift on the original #494949 (2.14:1).
--
-- Contrast ratios below are measured against bg (#121212).
-- Returns a BUILDER so each theme gets a fresh, independent table.
-- `puremono.lua`   = pure (this, untouched).
-- `venommono.lua`  = this + a two-tier red on types and keywords.

return function()
    local c = {
        bg = '#121212',
        bg_alt = '#1c1c1c', -- CursorLine, floats
        gray1 = '#262626', -- surface: popups, one_bg2/3   (fill, never text)
        gray2 = '#333333', -- border: splits, indent guides (line, never text)

        -- text ramp — gray3 is the floor, nothing dimmer carries text
        gray3 = '#5e5e5e', -- FLOOR   2.89:1  comments
        gray4 = '#767676', --         4.13:1  keywords, grey types  (red in venommono)
        gray5 = '#8c8c8c', --         5.57:1  fields, properties
        gray6 = '#a0a0a0', --         7.17:1  functions, methods
        gray7 = '#b8b8b8', --         9.44:1  params, imports, builtins
        gray8 = '#d0d0d0', --        12.14:1  variables
        gray9 = '#e4e4e4', --        14.73:1  strings

        fg = '#f2f2f2', --           16.73:1  operators, numbers, punctuation
        fg_alt = '#e4e4e4',
    }

    local M = { colors = c }

    M.base_30 = {
        white = c.fg,
        darker_black = '#0c0c0c',
        black = c.bg, --  nvim bg (#121212)
        black2 = '#181818',
        one_bg = c.bg_alt,
        one_bg2 = '#202020',
        one_bg3 = c.gray1,
        grey = c.gray2,
        grey_fg = c.gray3, -- comments
        grey_fg2 = c.gray4,
        light_grey = c.gray4,
        red = c.gray6,
        baby_pink = c.gray6,
        pink = c.gray6,
        line = '#2a2a2a',
        green = c.gray6,
        vibrant_green = c.gray6,
        nord_blue = c.gray7,
        blue = c.gray7,
        yellow = c.gray7,
        sun = c.gray7,
        purple = c.gray7,
        dark_purple = c.gray6,
        teal = c.gray6,
        orange = c.gray7,
        cyan = c.gray6,
        statusline_bg = '#0e0e0e',
        lightbg = '#242424',
        pmenu_bg = c.gray6,
        folder_bg = c.gray7,
    }

    M.base_16 = {
        base00 = c.bg,
        base01 = '#181818',
        base02 = c.bg_alt,
        base03 = c.gray3, -- comments
        base04 = c.gray4,
        base05 = c.fg, -- default fg / operators / punctuation
        base06 = c.fg_alt,
        base07 = c.gray9,
        base08 = c.gray7, -- params
        base09 = c.fg, -- numbers / constants
        base0A = c.gray4, -- types / attrs
        base0B = c.gray9, -- strings
        base0C = c.gray9, -- string escape
        base0D = c.gray6, -- functions
        base0E = c.gray4, -- keywords
        base0F = c.gray4, -- punctuation special / deprecated
    }

    M.type = 'dark'

    -- exact per-group reproduction of monochrome/theme.lua, on the new ramp
    M.polish_hl = {
        treesitter = {
            -- variables / fields / params
            ['@variable'] = { fg = c.gray8 },
            ['@variable.builtin'] = { fg = c.gray8 },
            ['@variable.parameter'] = { fg = c.gray7 },
            ['@variable.member'] = { fg = c.gray5 },
            ['@variable.member.key'] = { fg = c.gray5 },
            ['@property'] = { fg = c.gray5 },
            ['@field'] = { fg = c.gray5 },
            -- modules / namespaces
            ['@module'] = { fg = c.gray4 },
            ['@namespace'] = { fg = c.gray4 },
            -- constants / numbers / literals
            ['@constant'] = { fg = c.fg },
            ['@constant.builtin'] = { fg = c.gray7 }, -- was gray3 = comment grey (2.14:1)
            ['@constant.macro'] = { fg = c.fg },
            ['@number'] = { fg = c.fg, bold = true },
            ['@number.float'] = { fg = c.fg, bold = true },
            ['@boolean'] = { fg = c.fg, bold = true },
            ['@float'] = { fg = c.fg, bold = true },
            ['@character'] = { fg = c.fg },
            ['@constructor'] = { fg = c.fg },
            -- strings
            ['@string'] = { fg = c.gray9 },
            ['@string.regex'] = { fg = c.gray9 },
            ['@string.regexp'] = { fg = c.gray9 },
            ['@string.escape'] = { fg = c.gray9 },
            -- keywords / conditionals / repeat
            ['@keyword'] = { fg = c.gray4 },
            ['@keyword.function'] = { fg = c.gray4 },
            ['@keyword.operator'] = { fg = c.gray4 },
            ['@keyword.return'] = { fg = c.gray4 },
            ['@keyword.conditional'] = { fg = c.gray4 },
            ['@keyword.conditional.ternary'] = { fg = c.gray4 },
            ['@keyword.repeat'] = { fg = c.gray4 },
            ['@keyword.exception'] = { fg = c.gray4 },
            ['@keyword.storage'] = { fg = c.gray4 },
            ['@conditional'] = { fg = c.gray4 },
            ['@repeat'] = { fg = c.gray4 },
            ['@exception'] = { fg = c.gray4 },
            -- includes / imports
            ['@keyword.import'] = { fg = c.gray7 },
            ['@include'] = { fg = c.gray7 },
            -- functions / methods; builtins gray4
            ['@function'] = { fg = c.gray6 },
            ['@function.call'] = { fg = c.gray6 },
            ['@function.method'] = { fg = c.gray6 },
            ['@function.method.call'] = { fg = c.gray6 },
            ['@function.macro'] = { fg = c.gray6 },
            ['@function.builtin'] = { fg = c.gray4 },
            ['@method'] = { fg = c.gray6 },
            -- operators / punctuation
            ['@operator'] = { fg = c.fg },
            ['@punctuation.bracket'] = { fg = c.fg },
            ['@punctuation.delimiter'] = { fg = c.fg },
            ['@punctuation.special'] = { fg = c.fg },
            ['@label'] = { fg = c.fg },
            ['@symbol'] = { fg = c.fg },
            ['@tag'] = { fg = c.fg },
            ['@tag.delimiter'] = { fg = c.fg },
            ['@tag.attribute'] = { fg = c.gray7 },
            ['@text'] = { fg = c.fg },
            -- types
            ['@type'] = { fg = c.gray4 },
            ['@type.builtin'] = { fg = c.gray4 },
            ['@type.definition'] = { fg = c.gray7 },
            ['@attribute'] = { fg = c.gray7 },
            -- comments — the floor; italic keeps them separable from keywords
            ['@comment'] = { fg = c.gray3, italic = true },
            ['@comment.documentation'] = { fg = c.gray3, italic = true },

            -- LSP semantic tokens (base46 leaves these unpinned -> they leaked
            -- tokyonight's cyan onto traits). Pin every one to a gray so the pure
            -- theme stays monochrome even with rust-analyzer attached.
            ['@lsp.type.class'] = { fg = c.gray4 },
            ['@lsp.type.struct'] = { fg = c.gray4 },
            ['@lsp.type.interface'] = { fg = c.gray4 }, -- traits
            ['@lsp.type.enum'] = { fg = c.gray4 },
            ['@lsp.type.type'] = { fg = c.gray4 },
            ['@lsp.type.builtinType'] = { fg = c.gray4 },
            ['@lsp.type.typeAlias'] = { fg = c.gray7 },
            ['@lsp.type.typeParameter'] = { fg = c.gray7 },
            ['@lsp.type.namespace'] = { fg = c.gray4 },
            ['@lsp.type.property'] = { fg = c.gray5 },
            ['@lsp.type.parameter'] = { fg = c.gray7 },
            ['@lsp.type.variable'] = { fg = c.gray8 },
            ['@lsp.type.function'] = { fg = c.gray6 },
            ['@lsp.type.method'] = { fg = c.gray6 },
            ['@lsp.type.macro'] = { fg = c.gray6 },
            ['@lsp.type.decorator'] = { fg = c.gray6 },
            ['@lsp.type.enumMember'] = { fg = c.fg },
            ['@lsp.type.lifetime'] = { fg = c.gray4 },
            ['@lsp.type.keyword'] = { fg = c.gray4 },
            ['@lsp.type.comment'] = { fg = c.gray3, italic = true },
            ['@lsp.type.string'] = { fg = c.gray9 },
            ['@lsp.type.number'] = { fg = c.fg, bold = true },
            ['@lsp.type.operator'] = { fg = c.fg },
        },

        syntax = {
            Comment = { fg = c.gray3, italic = true },
            String = { fg = c.gray9 },
            Character = { fg = c.fg },
            Number = { fg = c.fg, bold = true },
            Float = { fg = c.fg, bold = true },
            Boolean = { fg = c.fg, bold = true },
            Constant = { fg = c.fg },
            Identifier = { fg = c.gray8 },
            Function = { fg = c.gray6 },
            Statement = { fg = c.gray4 },
            Keyword = { fg = c.gray4 },
            Conditional = { fg = c.gray4 },
            Repeat = { fg = c.gray4 },
            Operator = { fg = c.fg },
            Type = { fg = c.gray4 },
            Structure = { fg = c.gray4 },
            Typedef = { fg = c.gray7 },
            PreProc = { fg = c.gray4 },
            Include = { fg = c.gray7 },
            Define = { fg = c.gray3 },
            Macro = { fg = c.gray6 },
            Special = { fg = c.fg },
            Delimiter = { fg = c.fg },
            Label = { fg = c.fg },
        },

        defaults = {
            -- monochrome inverts the selection: dark text on light block (very visible)
            Visual = { fg = c.bg, bg = c.fg },
            VisualNOS = { fg = c.bg, bg = c.fg },
            CursorLine = { bg = c.bg_alt },
            MatchParen = { bold = true },
        },
    }

    return M
end
