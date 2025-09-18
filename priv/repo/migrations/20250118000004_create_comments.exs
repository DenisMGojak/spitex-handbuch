defmodule SpitexHandbuch.Repo.Migrations.CreateComments do
  use Ecto.Migration

  def change do
    create table(:comments, primary_key: false) do
      add :id, :uuid, primary_key: true
      add :content, :text, null: false
      add :status, :string, default: "pending"
      add :author_name, :string
      add :author_email, :string
      add :section_reference, :string
      add :metadata, :map, default: %{}
      add :page_id, references(:pages, type: :uuid, on_delete: :delete_all), null: false
      add :user_id, references(:users, type: :uuid, on_delete: :nilify_all)

      timestamps(type: :utc_datetime)
    end

    create index(:comments, [:page_id])
    create index(:comments, [:user_id])
    create index(:comments, [:status])
  end
end
