defmodule SpitexHandbuch.Domain do
  use Ash.Domain

  resources do
    resource SpitexHandbuch.Accounts.User
    resource SpitexHandbuch.Accounts.Token
    resource SpitexHandbuch.Handbook.Page
    resource SpitexHandbuch.Handbook.Comment
  end
end
