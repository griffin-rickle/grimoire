defmodule Grimoire.Telemetry do
  require Logger

  def handle_event([:grimoire, :stage, :handle_events], measurements, metadata, _config) do
    duration_ms = System.convert_time_unit(measurements.duration, :native, :millisecond)
    Logger.info("[#{metadata.stage}] handled #{metadata.batch_size} events in #{duration_ms}ms")
  end
end
