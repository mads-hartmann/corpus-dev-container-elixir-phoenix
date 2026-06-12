defmodule CorpusDevContainerElixirPhoenixWeb.PageController do
  use Phoenix.Controller, formats: [:json]

  def index(conn, _params) do
    json(conn, %{message: "Hello from Elixir Phoenix"})
  end

  def healthz(conn, _params) do
    json(conn, %{status: "ok", framework: "phoenix"})
  end
end
