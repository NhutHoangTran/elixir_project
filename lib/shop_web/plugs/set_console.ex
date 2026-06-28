defmodule ShopWeb.Plugs.SetConsole do
  import Plug.Conn

  @valid_consoles ["pc", "xbox", "playstation", "nintendo"]

  @spec init(any()) :: any()
  def init(defaul_console), do: defaul_console

  @spec call(Plug.Conn.t(), any()) :: Plug.Conn.t()
  def call(%Plug.Conn{:params => %{"console" => console}} = conn, _opts)
  when console in @valid_consoles do
    conn
    |> assign(:console, console)
    |> put_resp_cookie("console", console, max_age: :timer.hours(24) * 30)
  end

  def call(%Plug.Conn{:cookies => %{"console" => console}} = conn, _opts)
  when console in @valid_consoles do
    conn
    |> assign(:console, console)
  end

  def call(%Plug.Conn{} = conn, defaul_console) do
    IO.inspect("The connectiong on defaul console!")
    conn
    |> assign(:console, defaul_console)
    |> put_resp_cookie("console", defaul_console, max_age: :timer.hours(24) * 30)
  end
end
