defmodule OskissueWeb.RestApi.Router do
  use OskissueWeb, :router

  pipeline :spec do
    plug Oaskit.Plugs.SpecProvider, spec: OskissueWeb.RestApi.ApiSpec
  end

  scope "/", OskissueWeb.RestApi do
    pipe_through :spec

    post "/create", UserController, :create
  end
end
