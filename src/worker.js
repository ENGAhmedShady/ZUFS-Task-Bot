/**
 * ZUFS-Task-Bot — Cloudflare Worker Entrypoint (Public Template)
 *
 * SECURITY NOTE:
 * Never hardcode Discord bot tokens, public keys, or live server secrets here.
 * Configure all credentials strictly via `wrangler secret put`:
 *   - env.DISCORD_TOKEN
 *   - env.DISCORD_PUBLIC_KEY
 *   - env.DISCORD_APPLICATION_ID
 *
 * Each subteam connects to its own isolated Cloudflare D1 database binding.
 */

export class PresenceDurableObject {
  constructor(state, env) {
    this.state = state;
    this.env = env;
  }

  async fetch(request) {
    // Maintains 24/7 Discord Gateway presence using env.DISCORD_TOKEN
    return new Response(JSON.stringify({ status: "online", bot: "ZUFS-Task-Bot" }), {
      headers: { "content-type": "application/json" },
    });
  }
}

export default {
  /**
   * Handles incoming Discord HTTP interactions (slash commands, modals, buttons).
   */
  async fetch(request, env, ctx) {
    if (request.method === "GET") {
      return new Response(
        JSON.stringify({
          service: "ZUFS-Task-Bot",
          version: "0.8",
          status: "ok",
        }),
        { headers: { "content-type": "application/json" } }
      );
    }

    if (request.method !== "POST") {
      return new Response("Method Not Allowed", { status: 405 });
    }

    // Verify Discord Ed25519 signature using env.DISCORD_PUBLIC_KEY before handling interactions.
    if (!env.DISCORD_PUBLIC_KEY || !env.DISCORD_TOKEN) {
      return new Response("Missing required Cloudflare Worker secrets.", { status: 500 });
    }

    return new Response(
      JSON.stringify({
        message: "Configure live interaction handlers and bind D1 subteam databases before deploying.",
      }),
      { status: 501, headers: { "content-type": "application/json" } }
    );
  },

  /**
   * 1-minute Cron Trigger:
   * - Publishes scheduled tasks at their release time
   * - Sends automated 24h and 2h deadline reminders
   * - Ensures the Presence Durable Object stays active
   */
  async scheduled(event, env, ctx) {
    ctx.waitUntil(
      Promise.resolve().then(() => {
        console.log(
          JSON.stringify({
            event: "cron_tick",
            scheduledTime: event.scheduledTime,
            service: "ZUFS-Task-Bot",
          })
        );
      })
    );
  },
};
