defmodule OskissueWeb.RestApi.UserController do
  use OskissueWeb, :controller

  @user_schema %{
    type: :object,
    title: "User",
    properties: %{
      name: %{type: :string, minLength: 1},
      email: %{type: :string, format: :email},
      age: %{type: :integer, minimum: 0}
    },
    required: [:name, :email]
  }

  operation :create,
    summary: "Create a new user",
    request_body: {
      %{
        type: :object,
        properties: %{
          name: %{type: :string, minLength: 1},
          email: %{type: :string, format: :email},
          age: %{type: :integer, minimum: 18}
        },
        required: [:name, :email]
      },
      description: "The user payload"
    },
    parameters: [
      source: [in: :query, schema: %{type: :string}, required: false]
    ],
    responses: [ok: {@user_schema, []}]

  def create(conn, _params) do
    user_data = body_params(conn)

    conn
    |> put_resp_content_type("application/json")
    |> send_resp(:ok, Jason.encode!(user_data))
  end
end
