local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local d = ls.dynamic_node
local fmta = require("luasnip.extras.fmt").fmta

local helpers = require("plugins.lsp.snippets.helpers")
local get_visual = helpers.get_visual

-- Math context detection 
local typst = {}
typst.in_mathzone = function() return vim.fn['typst#in_math']() == 1 end
typst.in_text = function() return not typst.in_mathzone() end

-- Return snippet tables
return
{
  -- SUBSCRIPT AND SUPERSCRIPT
  s({trig = "([%w%)%]%}])__", wordTrig=false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>^(<>)_(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
        i(2),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUPERSCRIPT
  -- Places the first alphanumeric character after the trigger into a superscript.
  s({trig = '([%w%)%]%}]):([%w])', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>^(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        f( function(_, snip) return snip.captures[2] end ),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  -- Places the first alphanumeric character after the trigger into a subscript.
  s({trig = '([%w%)%]%}]);([%w])', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        f( function(_, snip) return snip.captures[2] end ),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- EULER'S NUMBER SUPERSCRIPT SHORTCUT
  s({trig = '([^%a])ee', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>e^(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        d(1, get_visual)
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- ZERO SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])00', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("0")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- ONE SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])11', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("1")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])22', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("2")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])33', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("3")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- 4 SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])44', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("4")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- 5 SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])55', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("5")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- MINUS ONE SUPERSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])-1', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>^(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("-1")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- MINUS TWO SUPERSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])-2', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>^(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("-2")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])xx', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("x")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])yy', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("y")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])zz', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("z")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])rr', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("r")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])RR', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("R")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])phi', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("phi.alt")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])theta', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("theta")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  s({trig = '([%a%)%]%}]);t', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("theta")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- J SUBSCRIPT SHORTCUT (since jk triggers snippet jump forward)
  s({trig = '([%a%)%]%}])JJ', wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("j")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUBSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])alt', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>.<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("alt")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- PLUS SUPERSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])%+%+', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>^<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("+")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- COMPLEMENT SUPERSCRIPT
  s({trig = '([%a%)%]%}])CC', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>^{<>}",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("\\complement")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- CONJUGATE (STAR) SUPERSCRIPT SHORTCUT
  s({trig = '([%a%)%]%}])%*%*', regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>^<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        t("*")
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- VECTOR
  s({trig = "([^%a])vv", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>va(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        d(1, get_visual),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- DEFAULT UNIT VECTOR WITH SUBSCRIPT, i.e. \unitvector_{}
  s({trig = "([^%a])ue", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>vu(a_<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        d(1, get_visual),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- UNIT VECTOR WITH HAT, i.e. \uvec{}
  s({trig = "([^%a])vu", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>vu(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        d(1, get_visual),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- MATRIX, i.e. \vec
  s({trig = "([^%a])mt", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>bold(upright(<>))",
      {
        f( function(_, snip) return snip.captures[1] end ),
        d(1, get_visual),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- FRACTION
  s({trig = "([^%a])ff", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<><> / <>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        d(1, get_visual),
        i(2),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- ABSOLUTE VALUE
  s({trig = "([^%a])aa", regTrig = true, wordTrig = false, snippetType="autosnippet"},
    fmta(
      "<>abs(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        d(1, get_visual),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SQUARE ROOT
  s({trig = "([^%\\])sq", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>sqrt(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        d(1, get_visual),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- LOGARITHM WITH BASE SUBSCRIPT
  s({trig = "([^%a%\\])ll", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>log_<>(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
        i(2),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- NATURAL LOGARITHM
  s({trig = "([^%a%\\])ln", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>ln(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- BASE 10 LOGARITHM
  s({trig = "([^%a%\\])lg", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>log(<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- DERIVATIVE with denominator only
  s({trig = "([^%a])dV", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>dv(,<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        d(1, get_visual),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- DERIVATIVE with numerator and denominator
  s({trig = "([^%a])dvv", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>dv(<>,<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
        i(2)
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- DERIVATIVE with numerator, denominator, and higher-order argument
  s({trig = "([^%a])ddv", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>dv(<>,<>,<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
        i(2),
        i(3),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- PARTIAL DERIVATIVE with denominator only
  s({trig = "([^%a])pV", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>pdv(,<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        d(1, get_visual),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- PARTIAL DERIVATIVE with numerator and denominator
  s({trig = "([^%a])pvv", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>pdv(<>,<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
        i(2)
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- PARTIAL DERIVATIVE with numerator, denominator, and higher-order argument
  s({trig = "([^%a])ppv", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>pdv(<>,<>,<>)",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
        i(2),
        i(3),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUM with lower limit
  s({trig = "([^%a])sM", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>sum_<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- SUM with upper and lower limit
  s({trig = "([^%a])smm", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>sum_<>^<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
        i(2),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- INTEGRAL with upper and lower limit
  s({trig = "([^%a])intt", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>integral_<>^<>",
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
        i(2),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- INTEGRAL from positive to negative infinity
  s({trig = "([^%a])intf", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      "<>integral_(-oo)^(oo)",
      {
        f( function(_, snip) return snip.captures[1] end ),
      }
    ),
    {condition = typst.in_mathzone}
  ),
  -- MATH ENVIRONMENT
  s({trig = "^mm", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      [[
      <>$
        <>
      $
      ]],
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
      }
    ),
    {condition = not typst.in_mathzone}
  ),
  -- BOX
  s({trig = "^bb", wordTrig = false, regTrig = true, snippetType="autosnippet"},
    fmta(
      [[
      <>#align(center)[#box(stroke: black, inset: 0.5em)[
      $
        <>
      $
      <>
      ]],
      {
        f( function(_, snip) return snip.captures[1] end ),
        i(1),
        i(2, "]]")
      }
    ),
    {condition = not typst.in_mathzone}
  ),
  -- BASIC INTEGRAL SYMBOL, i.e. \int
  s({trig = "in1", snippetType="autosnippet"},
    {
      t("integral"),
    },
    {condition = typst.in_mathzone}
  ),
  -- DOUBLE INTEGRAL, i.e. \iint
  s({trig = "in2", snippetType="autosnippet"},
    {
      t("integral.double"),
    },
    {condition = typst.in_mathzone}
  ),
  -- TRIPLE INTEGRAL, i.e. \iiint
  s({trig = "in3", snippetType="autosnippet"},
    {
      t("integral.triple"),
    },
    {condition = typst.in_mathzone}
  ),
  -- CLOSED SINGLE INTEGRAL, i.e. \oint
  s({trig = "oi1", snippetType="autosnippet"},
    {
      t("integral.cont"),
    },
    {condition = typst.in_mathzone}
  ),
  -- CLOSED DOUBLE INTEGRAL, i.e. \oiint
  s({trig = "oi2", snippetType="autosnippet"},
    {
      t("integral.surf"),
    },
    {condition = typst.in_mathzone}
  ),
  -- CLOSED TRIPLE INTEGRAL, i.e. \oiint
  s({trig = "oi3", snippetType="autosnippet"},
    {
      t("integral.vol"),
    },
    {condition = typst.in_mathzone}
  ),
  -- LAPLACIAN OPERATOR, i.e. \laplacian
  s({trig = "laa", snippetType="autosnippet"},
    {
      t("laplacian "),
    },
    {condition = typst.in_mathzone}
  ),
  -- PARALLEL SYMBOL, i.e. \parallel
  s({trig = "||", snippetType="autosnippet"},
    {
      t("parallel "),
    }
  ),
  -- EQUIV, i.e. \equiv
  s({trig = "eqq", snippetType="autosnippet"},
    {
      t("equiv "),
    }
  ),
  -- APPROX, i.e. \approx
  s({trig = "px", snippetType="autosnippet"},
    {
      t("approx "),
    },
    {condition = typst.in_mathzone}
  ),
  -- PROPTO, i.e. \propto (proportional to)
  s({trig = "pt", snippetType="autosnippet"},
    {
      t("prop "),
    },
    {condition = typst.in_mathzone}
  ),
  -- IMPLIES, i.e. \implies
  s({trig = ">>", snippetType="autosnippet"},
    {
      t("=> "),
    }
  ),
  -- DOT PRODUCT, i.e. \cdot
  s({trig = ",.", snippetType="autosnippet"},
    {
      t("dot "),
    }
  ),
  -- CROSS PRODUCT, i.e. \times
  s({trig = "xx", snippetType="autosnippet"},
    {
      t("times "),
    }
  ),
  s({trig=";a", snippetType="autosnippet"},
    {
      t("alpha"),
  }),
  s({trig=";b", snippetType="autosnippet"},
    {
      t("beta"),
  }),
  s({trig=";g", snippetType="autosnippet"},
    {
      t("gamma"),
  }),
  s({trig=";G", snippetType="autosnippet"},
    {
      t("Gamma"),
  }),
  s({trig=";d", snippetType="autosnippet"},
    {
      t("delta"),
  }),
  s({trig=";D", snippetType="autosnippet"},
    {
      t("Delta"),
  }),
  s({trig=";e", snippetType="autosnippet"},
    {
      t("epsilon"),
  }),
  s({trig=";ve", snippetType="autosnippet"},
    {
      t("varepsilon"),
  }),
  s({trig=";z", snippetType="autosnippet"},
    {
      t("zeta"),
  }),
  s({trig=";h", snippetType="autosnippet"},
    {
      t("eta"),
  }),
  s({trig=";o", snippetType="autosnippet"},
    {
      t("theta"),
  }),
  s({trig=";vo", snippetType="autosnippet"},
    {
      t("vartheta"),
  }),
  s({trig=";O", snippetType="autosnippet"},
    {
      t("Theta"),
  }),
  s({trig=";k", snippetType="autosnippet"},
    {
      t("kappa"),
  }),
  s({trig=";l", snippetType="autosnippet"},
    {
      t("lambda"),
  }),
  s({trig=";L", snippetType="autosnippet"},
    {
      t("Lambda"),
  }),
  s({trig=";m", snippetType="autosnippet"},
    {
      t("mu"),
  }),
  s({trig=";n", snippetType="autosnippet"},
    {
      t("nu"),
  }),
  s({trig=";x", snippetType="autosnippet"},
    {
      t("xi"),
  }),
  s({trig=";X", snippetType="autosnippet"},
    {
      t("Xi"),
  }),
  s({trig=";i", snippetType="autosnippet"},
    {
      t("pi"),
  }),
  s({trig=";I", snippetType="autosnippet"},
    {
      t("Pi"),
  }),
  s({trig=";r", snippetType="autosnippet"},
    {
      t("rho"),
  }),
  s({trig=";s", snippetType="autosnippet"},
    {
      t("sigma"),
  }),
  s({trig=";S", snippetType="autosnippet"},
    {
      t("Sigma"),
  }),
  s({trig=";t", snippetType="autosnippet"},
    {
      t("tau"),
  }),
  s({trig=";f", snippetType="autosnippet"},
    {
      t("phi"),
  }),
  s({trig=";vf", snippetType="autosnippet"},
    {
      t("varphi"),
  }),
  s({trig=";F", snippetType="autosnippet"},
    {
      t("Phi"),
  }),
  s({trig=";c", snippetType="autosnippet"},
    {
      t("chi"),
  }),
  s({trig=";p", snippetType="autosnippet"},
    {
      t("psi"),
  }),
  s({trig=";P", snippetType="autosnippet"},
    {
      t("Psi"),
  }),
  s({trig=";w", snippetType="autosnippet"},
    {
      t("omega"),
  }),
  s({trig=";W", snippetType="autosnippet"},
    {
      t("Omega"),
  }),
}
