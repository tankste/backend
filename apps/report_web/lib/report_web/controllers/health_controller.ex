defmodule Tankste.ReportWeb.HealthController do
  use Tankste.ReportWeb, :controller

  alias Tankste.Report.Reports
  alias Tankste.Station.Stations
  alias Tankste.Station.OpenTimes
  alias Tankste.Station.Prices

  def show(conn, _params) do
    Reports.list(limit: 10)
    Stations.list(limit: 10)
    OpenTimes.list(limit: 10)
    Prices.list(limit: 10)

    conn
    |> json(%{status: "ok", version: version_string()})
  end

  defp version_string() do
    Application.spec(:report_web, :vsn) |> to_string()
  end
end
