import { defineConfig } from "vite-plus";

export default defineConfig({
  pack: {
    // emulate reads these fonts and its favicon relative to the bundled modules.
    copy: ["node_modules/emulate/dist/fonts"],
  },
  staged: {
    "*": "vp check --fix",
  },
  lint: {
    options: { typeAware: true, typeCheck: true },
  },
});
