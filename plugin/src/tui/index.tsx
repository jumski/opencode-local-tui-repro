import type { TuiPlugin } from "@opencode-ai/plugin/tui";

import { value } from "./view";

const tui: TuiPlugin = async () => {
  void value;
};

export default { id: "repro.min", tui };
