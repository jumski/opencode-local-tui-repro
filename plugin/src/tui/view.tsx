export function createReproCommand(open: () => void) {
  return {
    title: "Open Repro Dialog",
    value: "repro.open",
    slash: { name: "repro" },
    onSelect: open,
  };
}
