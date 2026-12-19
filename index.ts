import { createEmulator } from "emulate";

console.log("Starting emulator...");

const secret = process.env.EMULATE_SECRET ?? "GOCSPX-secret";
const port = Number(process.env.EMULATE_PORT ?? 80);
const uris: string[] = process.env.EMULATE_URIS ? JSON.parse(process.env.EMULATE_URIS) : [];

const users = Array.from({ length: 20 }).map((_, i) => ({
  email: `user${i}@example.com`,
  name: `Test User ${i}`,
}));

const google = createEmulator({
  service: "google",
  port,
  hostname: process.env.EMULATE_HOST ?? "127.0.0.1",
  seed: {
    google: {
      users,
      oauth_clients: [
        {
          client_id: "my-client-id.apps.googleusercontent.com",
          client_secret: secret,
          redirect_uris: ["localhost", "127.0.0.1", ...uris],
        },
      ],
    },
  },
});

let closing = false;

async function shutdown() {
  if (closing) return;
  closing = true;
  console.log("Closing emulator...");
  const emulator = await google;
  await emulator.close();
}

process.on("SIGINT", shutdown);
process.on("SIGTERM", shutdown);

await google;
