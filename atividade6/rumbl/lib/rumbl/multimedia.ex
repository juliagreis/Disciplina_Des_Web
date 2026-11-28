defmodule Rumbl.Multimedia do
  @moduledoc """
  The Multimedia context.
  """

  alias Rumbl.Multimedia.Video

  def list_videos do
    [
      %Video{id: "1", title: "Elixir Conf Keynote", url: "https://youtube.com/watch?v=1"},
      %Video{id: "2", title: "Phoenix 1.8 Features", url: "https://youtube.com/watch?v=2"}
    ]
  end

  def get_video(id) do
    Enum.find(list_videos(), fn video -> video.id == id end)
  end
end
