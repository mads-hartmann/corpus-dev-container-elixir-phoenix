defmodule CorpusDevContainerElixirPhoenix.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {Phoenix.PubSub, name: CorpusDevContainerElixirPhoenix.PubSub},
      CorpusDevContainerElixirPhoenixWeb.Endpoint
    ]

    Supervisor.start_link(children,
      strategy: :one_for_one,
      name: CorpusDevContainerElixirPhoenix.Supervisor
    )
  end

  @impl true
  def config_change(changed, _new, removed) do
    CorpusDevContainerElixirPhoenixWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
