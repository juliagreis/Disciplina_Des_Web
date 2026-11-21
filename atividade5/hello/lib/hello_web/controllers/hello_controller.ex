defmodule HelloWeb.HelloController do
  use HelloWeb, :controller

  # Exercícios guiados (/hello e /hello/:name)
  def world(conn, %{"name" => nome}) do
    render(conn, :world, name: nome)
  end

  def world(conn, _params) do
    render(conn, :world, name: "world")
  end

  # Atividade Prática Integradora (/saudacao/:lang/:name)
  def saudacao(conn, %{"lang" => "pt", "name" => nome}) do
    conn
    |> put_layout(html: false)
    |> render(:saudacao, saudacao: "Olá", name: nome, page_title: "Page")
  end

  def saudacao(conn, %{"lang" => "en", "name" => nome}) do
    conn
    |> put_layout(html: false)
    |> render(:saudacao, saudacao: "Hello", name: nome, page_title: "Page")
  end

  def saudacao(conn, %{"lang" => _outro, "name" => nome}) do
    conn
    |> put_layout(html: false)
    |> render(:saudacao, saudacao: "Olá", name: nome, page_title: "Page")
  end
end
