defmodule SpitexHandbuch.Handbook.Comment do
  use Ash.Resource,
    domain: SpitexHandbuch.Domain,
    data_layer: AshPostgres.DataLayer

  postgres do
    table "comments"
    repo SpitexHandbuch.Repo
  end

  attributes do
    uuid_primary_key :id
    attribute :content, :string, allow_nil?: false, public?: true
    attribute :status, :string, default: "pending", public?: true
    attribute :author_name, :string, public?: true
    attribute :author_email, :string, public?: true
    attribute :section_reference, :string, public?: true
    attribute :metadata, :map, default: %{}, public?: true
    timestamps()
  end

  relationships do
    belongs_to :page, SpitexHandbuch.Handbook.Page, allow_nil?: false, public?: true
    belongs_to :user, SpitexHandbuch.Accounts.User, allow_nil?: true, public?: true
  end

  actions do
    defaults [:read, :create, :update, :destroy]

    create :create_comment do
      accept [:content, :author_name, :author_email, :section_reference, :page_id, :user_id]
      change set_context(%{private: %{actor: %{role: "user"}}})
    end

    read :by_page do
      argument :page_id, :uuid, allow_nil?: false
      filter expr(page_id == ^arg(:page_id))
    end

    read :pending do
      filter expr(status == "pending")
    end

    read :approved do
      filter expr(status == "approved")
    end

    update :approve do
      accept []
      change set_attribute(:status, "approved")
    end

    update :reject do
      accept []
      change set_attribute(:status, "rejected")
    end
  end

  preparations do
    prepare build(load: [:page, :user])
  end

  code_interface do
    define :by_page, args: [:page_id]
    define :pending
    define :approved
    define :create_comment, args: [:content, :author_name, :author_email, :section_reference, :page_id, :user_id]
  end
end
