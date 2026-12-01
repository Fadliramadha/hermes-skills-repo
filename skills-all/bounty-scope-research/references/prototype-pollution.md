---
version: 1.0.0
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [bug-bounty, web, prototype-pollution, javascript]
---

# Prototype pollution (CWE-1321) — bounty research note

## When to Use

Use when a bounty target or a shared security tip points to prototype pollution in JavaScript or Node.js, and a scoped validation plan is needed.

## Core rule

Prototype pollution is not a finding by itself. User-controlled keys reach a recursive merge, clone, or set-by-path routine and write to `__proto__`, `constructor`, or `prototype`; a separate **gadget** later reads the planted property and causes impact. Treat pollution as potentially high severity until gadget analysis rules out impact, but never submit pollution alone as a vulnerability.

## Where to look

- JSON bodies, query strings, or params merged into config/options objects.
- Express `urlencoded({ extended: true })` query parsing, e.g. `?prefs[constructor][prototype][xxx]=true`.
- Hand-written `merge`/`extend`/deep-clone helpers and set-by-path utilities.
- Known vulnerable utility versions such as lodash before 4.17.12, jQuery `extend`, just-extend, merge.recursive.
- Client-side parsing of URL/hash data into config, followed by a DOM sink.

## Safe validation order

1. Confirm the host is explicitly in scope and that JS/Node testing is allowed.
2. Use a benign random marker, not a destructive key. Avoid `__proto__: null` and anything that can break a Node process; server-side pollution persists until restart and can affect other users.
3. Client-side: check whether the marker appears on plain objects after the app processes input, then trace it to a DOM sink. A refresh clears it.
4. Server-side: detect indirectly through behavior. On Express, polluting the `json spaces` key can make later JSON responses pretty-printed; also watch for status/header/content-negotiation changes or reflected extra properties.
5. Only after confirmation, identify a real gadget: auth flag, template engine option, command/exec option, path, or DOM sink.
6. Save request/response pairs, before/after behavior, library versions, and the gadget path. Do not report without impact.

## Impact classes

- Client-side: DOM XSS, client-side auth/state bypass.
- Server-side: config change, auth bypass, DoS, and rarely RCE through an exec/template gadget.

## Remediation to recommend

Reject `__proto__`, `constructor`, and `prototype` before assignment; use `Map` or `Object.create(null)` for untrusted dictionary data; validate structured input with a strict schema; update merge/clone libraries; freeze prototypes where compatible; use `Object.hasOwn(obj, key)` rather than inherited properties. Node's `--disable-proto=delete` is defense in depth only and does not stop `constructor.prototype`.

## References

OWASP Prototype Pollution Prevention Cheat Sheet; OWASP WSTG-INJT-21; Node.js Security Best Practices (CWE-1321); PortSwigger Research on server-side prototype pollution; CodeQL `js/prototype-pollution`.
