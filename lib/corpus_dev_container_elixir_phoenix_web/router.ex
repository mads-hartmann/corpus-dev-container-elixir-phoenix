defmodule CorpusDevContainerElixirPhoenixWeb.Router do
  use Phoenix.Router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", CorpusDevContainerElixirPhoenixWeb do
    pipe_through :api

    get "/", PageController, :index
    get "/healthz", PageController, :healthz
  end
end
