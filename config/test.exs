import Config

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :tedx, TedxWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "7XpO+/bPvH5R1zycEBdtrFVk+Oh4iiUIzqrt0yWscwNbJp9+GTAb7ORHFxqhL1Xy",
  server: false

# In test we don't send emails
config :tedx, Tedx.Mailer, adapter: Swoosh.Adapters.Test

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime
