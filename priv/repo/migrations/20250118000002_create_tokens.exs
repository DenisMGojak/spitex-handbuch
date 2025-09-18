defmodule SpitexHandbuch.Repo.Migrations.CreateTokens do
  use Ecto.Migration

  def change do
    create table(:tokens, primary_key: false) do
      add :id, :uuid, primary_key: true
      add :jti, :string, null: false
      add :aud, :string, null: false
      add :typ, :string, null: false
      add :iss, :string, null: false
      add :sub, :string, null: false
      add :exp, :bigint, null: false
      add :jwt, :text, null: false
      add :claims, :map, null: false

      timestamps(type: :utc_datetime)
    end

    create unique_index(:tokens, [:jti])
  end
end
