defmodule DeepSeekerWeb.PageController do
  use DeepSeekerWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
