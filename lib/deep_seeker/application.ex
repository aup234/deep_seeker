defmodule DeepSeeker.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    Ecto.DevLogger.install(DeepSeeker.Repo)
    children = [
      DeepSeekerWeb.Telemetry,
      DeepSeeker.Repo,
      {DNSCluster, query: Application.get_env(:deep_seeker, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: DeepSeeker.PubSub},
      # Start a worker by calling: DeepSeeker.Worker.start_link(arg)
      # {DeepSeeker.Worker, arg},
      # Start to serve requests, typically the last entry
      DeepSeekerWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: DeepSeeker.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    DeepSeekerWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
