defmodule CorpusDevContainerElixirPhoenix.MixProject do
  use Mix.Project

  def project do
    [
      app: :corpus_dev_container_elixir_phoenix,
      version: "0.1.0",
      elixir: "~> 1.15",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  def application do
    [
      mod: {CorpusDevContainerElixirPhoenix.Application, []},
      extra_applications: [:logger, :runtime_tools]
    ]
  end

  defp elixirc_paths(:test), do: ["lib"]
  defp elixirc_paths(_), do: ["lib"]

  defp deps do
    [
      {:bandit, "~> 1.5"},
      {:jason, "~> 1.4"},
      {:phoenix, "~> 1.7"}
    ]
  end
end
