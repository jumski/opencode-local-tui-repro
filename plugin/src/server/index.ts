import type { Plugin } from "@opencode-ai/plugin";

import { auth } from "./auth.ts";

const server: Plugin = async () => {
  void auth();
  return {};
};

export default { id: "repro.min", server };
