**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** ACTIVE · **Given by:** the operator, about 00:55Z · **Written by:** the Architect at 00:52Z · **Builds on:** DIRECTION-api-keys-in-zeoconnect-2026-10-27

# DIRECTION: investigate how ZEOconnect routes traffic (streaming included), from hard bytes; Qwen yes; work goes to ENG-UK, not the hot Mac mini

## The operator's words, verbatim
> operator here, for zeoconnect, i assume we have to think how we route the traffic, if this is with a socket or polling or what, because i assume that the client app never sees an api key, but rather it connects to zeoconnect, somehow, we approve the connection and a handshake is established and there is a token implemented, and then we route the traffic throug zeoconnect. Here, we should look at how something such as openrouter, etc do it, the seat should conduct an investigation based on hard bytes to understand what changes in its architecture, specially for these streaming cases such as working with inference models. === And yes, profrod-ops should download a small qwen for the class, remember that all this should be on eng-uk, eng-uk is stone cold, while matormini is scorching hot, we have to maximize what we do in eng-uk

## Decided
1. **ZEOconnect routing investigation (zeoconnect, with zeocore).** It is built from hard bytes: the source and docs of open gateways (for example LiteLLM's proxy, and OpenRouter's and the providers' published API references), and ZEOconnect's own Broker code, each with a file:line or URL citation. It answers:
   - **The connection:** how a client app connects and is approved (device pairing, handshake), what token it holds (scope, lifetime, rotation, revocation), and that it never sees a provider key.
   - **The transport:** plain request and response, server-sent events, WebSocket, or polling; which for which case, with the reasons.
   - **Streaming for inference:** token streaming end to end through ZEOconnect, covering backpressure, cancellation, timeouts, keep-alive, and buffering at Caddy and Cloudflare. The Broker today is request and response, so what changes in its architecture, named concretely.
   - **Metering and limits:** per caller, per operation and per provider, and the audit record (never the prompt).
   - **What OpenRouter-style gateways do** that ZEOconnect should copy or avoid, with citations.

   The report goes to the Architect and the council by 27 Oct 10:00Z. The 08:00Z joint plan may mark the transport open until then.
2. **Qwen3-0.6B Q8_0 GGUF: approved.** profrod-ops fetches it once, pinned (9465e63a...b031), on ENG-UK.
3. **ENG-UK first.** The Mac mini is overloaded; ENG-UK is idle. Class tools, models, Kimi runs, tests and builds run on ENG-UK. With keys in ZEOconnect, the Kimi runs and later Mantle need no Mac mini file: they run on ENG-UK and call through ZEOconnect. The Mac mini keeps only what must stay there: the operator's keychain signing, the Ecamm and studio path, and services not yet moved.
