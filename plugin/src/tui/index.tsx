import type { TuiPlugin } from "@opencode-ai/plugin/tui";

import { createReproCommand } from "./view";
import { ReproDialog } from "./dialog";

const tui: TuiPlugin = async (api) => {
  api.command.register(() => [
    createReproCommand(() => {
      api.ui.dialog.replace(() =>
        ReproDialog({ api, onClose: () => api.ui.dialog.clear() }),
      );
    }),
  ]);
};

export default { id: "repro.min", tui };
