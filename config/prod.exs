import Config

config :logger, level: :info

config :phoenix, :serve_endpoints, true

# Cockpit Web
config :cockpit_web, Tankste.CockpitWeb.Endpoint,
  debug_errors: false,
  force_ssl: [hsts: true]

# Fill Web
config :fill_web, Tankste.FillWeb.Endpoint,
  debug_errors: false,
  force_ssl: [hsts: true]

# Report Web
config :report_web, Tankste.ReportWeb.Endpoint,
  debug_errors: false,
  force_ssl: [hsts: true]

# Sponsor Web
config :sponsor_web, Heado.SponsorWeb.Endpoint,
  debug_errors: false,
  force_ssl: [hsts: true]

# Station Web
config :station_web, Heado.StationWeb.Endpoint,
  debug_errors: false,
  force_ssl: [hsts: true]
