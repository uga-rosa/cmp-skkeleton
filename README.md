# cmp-skkeleton

nvim-cmpのskkeletonソースです。

# Requirements

- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- [skkeleton](https://github.com/vim-skk/skkeleton)

# Usage

```lua
require("cmp").setup({
  ...
  sources = {
    ...
    { name = "skkeleton" },
  }
})
```

eggLikeNewlineを設定していれば通常の`<CR>`（`cmp.confirm({ select = true })`）で候補を確定できます。skkeletonが補完エンジンを自動判定しなくなった（[vim-skk/skkeleton#253](https://github.com/vim-skk/skkeleton/pull/253)）ため、使用するバックエンドの指定が必要です。定義の登録はこのプラグインが行うので、名前を選ぶだけです。

```lua
vim.fn["skkeleton#config"]({ completionBackend = "nvim-cmp" })
```

# Related project

- [rinx/cmp-skkeleton](https://github.com/rinx/cmp-skkeleton)
