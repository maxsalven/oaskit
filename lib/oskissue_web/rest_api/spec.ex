defmodule OskissueWeb.RestApi.ApiSpec do
  alias Oaskit.Spec.Paths
  alias Oaskit.Spec.Server
  use Oaskit

  @impl true
  def spec do
    %{
      openapi: "3.1.1",
      info: %{
        title: "My App API",
        version: "1.0.0",
        description: "Main HTTP API for My App"
      },
      servers: [Server.from_config(:oskissue, OskissueWeb.Endpoint)],
      paths: Paths.from_router(OskissueWeb.Router, filter: &String.starts_with?(&1.path, "/api/"))
    }
  end
end
