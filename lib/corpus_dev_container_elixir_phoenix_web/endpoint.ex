defmodule CorpusDevContainerElixirPhoenixWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :corpus_dev_container_elixir_phoenix

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug CorpusDevContainerElixirPhoenixWeb.Router
end
