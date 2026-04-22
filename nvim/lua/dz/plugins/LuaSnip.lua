return {
  'L3MON4D3/LuaSnip',
  config = function()
    local luasnip = require('luasnip')
    local extras = require('luasnip.extras')
    local s = luasnip.snippet
    local t = luasnip.text_node
    local i = luasnip.insert_node
    local r = extras.rep

    luasnip.add_snippets('all', {
      s('ec', { t('export const '), i(1), t(' = '), i(2), t(';') }),
      s('ef', { t('export function '), i(1), t('('), i(2), t({ ') {', '' }), i(3), t({ '', '}' }) }),
      s('uc', { t('useCallback(()=>{},[]);') }),
      s('um', { t('useMount(()=>{});') }),
      s('zn', { t('z.number()') }),
      s('zo', { t('z.object({'), i(1), t('})') }),
      s('zs', { t('z.string()') }),
      s('ZS', {
        t({ "import {z} from 'zod';", '', 'export const ' }),
        i(1),
        t(' = '),
        i(2),
        t({ '', 'export type ' }),
        i(3),
        t(' = z.infer<typeof '),
        r(1),
        t('>;'),
      }),
    })
  end,
}
