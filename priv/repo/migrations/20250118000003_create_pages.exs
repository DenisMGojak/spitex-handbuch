defmodule SpitexHandbuch.Repo.Migrations.CreatePages do
  use Ecto.Migration

  def change do
    create table(:pages, primary_key: false) do
      add :id, :uuid, primary_key: true
      add :title, :string, null: false
      add :slug, :string, null: false
      add :content, :text, null: false
      add :description, :string
      add :page_type, :string, default: "process"
      add :status, :string, default: "published"
      add :order, :integer, default: 0
      add :metadata, :map, default: %{}

      timestamps(type: :utc_datetime)
    end

    create unique_index(:pages, [:slug])
    create index(:pages, [:page_type])
    create index(:pages, [:status])
    create index(:pages, [:order])
  end
end
