--- nvim-cmpをskkeletonの補完バックエンドとして登録します。
---
--- skkeletonはeggLikeNewlineによる`<CR>`で候補を確定するために、補完メニューの
--- 表示状態と確定キーを知る必要があります。以前は自動判定していましたが、名前を
--- 付けて登録する形に変わった（vim-skk/skkeleton#253）ため、nvim-cmp用の定義を
--- こちらで登録します。ユーザーは名前を選ぶだけで済みます。

local M = {}

--- completionBackendに指定する名前
M.name = "nvim-cmp"

--- nvim-cmpのメニューの状態を返します。
--- `selected`はskkeletonの流儀に従い、候補が選択されていなければ負数です。
---@return { pum_visible: boolean, selected: integer }
function M.complete_info()
  -- Note: キー入力の度に呼ばれるので、読み込み済みの時だけ見る
  local cmp = package.loaded.cmp
  if not cmp or not cmp.visible() then
    return { pum_visible = false, selected = -1 }
  end
  return {
    pum_visible = true,
    selected = cmp.get_active_entry() ~= nil and 1 or -1,
  }
end

--- skkeletonに登録します。
---@return boolean registered 登録APIを持たないskkeletonではfalse
function M.register()
  return pcall(vim.fn["skkeleton#register_completion_backend"], M.name, {
    complete_info = M.complete_info,
    confirm_key = "<Cmd>lua require('cmp').confirm({select = true})",
  })
end

--- skkeletonが有効化される直前に登録します。
--- バックエンドは補完メニューが開いている間しか参照されないので、これで
--- 間に合います。
function M.setup()
  vim.api.nvim_create_autocmd("User", {
    group = vim.api.nvim_create_augroup("cmp_skkeleton_backend", { clear = true }),
    pattern = "skkeleton-enable-pre",
    once = true,
    callback = function()
      M.register()
    end,
    desc = "Register nvim-cmp as a skkeleton completion backend",
  })
end

return M
