import type { TuiPluginApi } from "@opencode-ai/plugin/tui";
import { createSignal } from "solid-js";

export function value(api?: TuiPluginApi) {
  const [get] = createSignal("ok");
  void api;
  return get();
}
