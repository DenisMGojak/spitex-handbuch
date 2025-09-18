defmodule SpitexHandbuch.Handbook.Page do
  use Ash.Resource,
    domain: SpitexHandbuch.Domain,
    data_layer: AshPostgres.DataLayer

  postgres do
    table "pages"
    repo SpitexHandbuch.Repo
  end

  attributes do
    uuid_primary_key :id
    attribute :title, :string, allow_nil?: false, public?: true
    attribute :slug, :string, allow_nil?: false, public?: true
    attribute :content, :string, allow_nil?: false, public?: true
    attribute :description, :string, public?: true
    attribute :page_type, :string, default: "process", public?: true
    attribute :status, :string, default: "published", public?: true
    attribute :order, :integer, default: 0, public?: true
    attribute :metadata, :map, default: %{}, public?: true
    timestamps()
  end

  identities do
    identity :unique_slug, [:slug]
  end

  relationships do
    has_many :comments, SpitexHandbuch.Handbook.Comment
  end

  actions do
    defaults [:read, :create, :update, :destroy]

    read :by_slug do
      argument :slug, :string, allow_nil?: false
      get? true
      filter expr(slug == ^arg(:slug))
    end

    read :published do
      filter expr(status == "published")
    end

    read :by_type do
      argument :page_type, :string, allow_nil?: false
      filter expr(page_type == ^arg(:page_type))
    end

    read :search do
      argument :query, :string, allow_nil?: false
      filter expr(
        contains(title, ^arg(:query)) or
        contains(content, ^arg(:query)) or
        contains(description, ^arg(:query))
      )
    end
  end

  preparations do
    prepare build(load: [:comments])
  end

  code_interface do
    define :by_slug, args: [:slug]
    define :search, args: [:query]
    define :published
    define :by_type, args: [:page_type]
  end
end
