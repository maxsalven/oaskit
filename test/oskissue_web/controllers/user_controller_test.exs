defmodule OskissueWeb.UserControllerTest do
  use OskissueWeb.ConnCase, async: true

  defp valid_response(conn, status) do
    Oaskit.Test.valid_response(OskissueWeb.RestApi.ApiSpec, conn, status)
  end

  test "success", %{conn: conn} do
    params = %{name: "Test", email: "test@example.com"}

    conn
    |> put_req_header("content-type", "application/json")
    |> post(~p"/api/create", params)
    |> valid_response(200)
  end
end
