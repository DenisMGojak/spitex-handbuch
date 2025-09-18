defmodule SpitexHandbuch.Accounts.Token do
  use Ash.Resource,
    domain: SpitexHandbuch.Domain,
    data_layer: AshPostgres.DataLayer,
    extensions: [AshAuthentication.TokenResource]

  postgres do
    table "tokens"
    repo SpitexHandbuch.Repo
  end

  token do
  end
end
