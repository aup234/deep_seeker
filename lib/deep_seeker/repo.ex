defmodule DeepSeeker.Repo do
  use Ecto.Repo,
    otp_app: :deep_seeker,
    adapter: Ecto.Adapters.Postgres
end
