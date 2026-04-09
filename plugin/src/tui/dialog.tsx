import type { TuiPluginApi } from "@opencode-ai/plugin/tui";
import { createSignal } from "solid-js";

type Props = {
  api: TuiPluginApi;
  onClose: () => void;
};

export function ReproDialog(props: Props) {
  const [state, setState] = createSignal("idle");

  const act = async () => {
    setState("loading");
    try {
      const open = await import("open");
      void open.default;
      setState("done");
    } catch {
      setState("error");
    }
    props.onClose();
  };

  return props.api.ui.DialogConfirm({
    title: "Repro Dialog",
    message: `state=${state()}`,
    onConfirm: act,
    onCancel: props.onClose,
  });
}
