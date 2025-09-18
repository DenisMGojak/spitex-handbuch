defmodule SpitexHandbuch.Accounts.User do
  use Ash.Resource,
    domain: SpitexHandbuch.Domain,
    data_layer: AshPostgres.DataLayer,
    extensions: [AshAuthentication]

  postgres do
    table "users"
    repo SpitexHandbuch.Repo
  end

  attributes do
    uuid_primary_key :id
    attribute :email, :ci_string, allow_nil?: false, public?: true
    attribute :hashed_password, :string, allow_nil?: false, sensitive?: true
    attribute :first_name, :string, public?: true
    attribute :last_name, :string, public?: true
    attribute :role, :string, default: "user", public?: true
    timestamps()
  end

  authentication do
    strategies do
      password :password do
        identity_field :email
        hashed_password_field :hashed_password
        hash_provider AshAuthentication.BcryptProvider
        confirmation_required? false
      end
    end

    tokens do
      enabled? true
      token_resource SpitexHandbuch.Accounts.Token
      signing_secret "your-secret-key-base-here"
      require_token_presence_for_authentication? true
    end
  end

  identities do
    identity :unique_email, [:email]
  end

  relationships do
    has_many :comments, SpitexHandbuch.Handbook.Comment
  end

  actions do
    defaults [:read, :destroy]

    create :register do
      accept [:email, :first_name, :last_name]
      change set_context(%{private: %{actor: %{role: "user"}}})
    end

    update :update_profile do
      accept [:first_name, :last_name, :email]
    end

    read :by_email do
      argument :email, :ci_string, allow_nil?: false
      get? true
      filter expr(email == ^arg(:email))
    end
  end

  preparations do
    prepare build(load: [:comments])
  end
end
