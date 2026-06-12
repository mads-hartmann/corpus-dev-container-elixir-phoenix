import Config

config :corpus_dev_container_elixir_phoenix,
  generators: [timestamp_type: :utc_datetime]

config :corpus_dev_container_elixir_phoenix, CorpusDevContainerElixirPhoenixWeb.Endpoint,
  adapter: Bandit.PhoenixAdapter,
  http: [ip: {0, 0, 0, 0}, port: String.to_integer(System.get_env("PORT") || "4000")],
  render_errors: [formats: [json: CorpusDevContainerElixirPhoenixWeb.ErrorJSON], layout: false],
  pubsub_server: CorpusDevContainerElixirPhoenix.PubSub,
  secret_key_base: "jV9I56AoEtRLWVwWJfMTmQCTGe6TJnCSIGsPgZR2btto5lNwuIZaXtz4We4tvALV",
  server: true
