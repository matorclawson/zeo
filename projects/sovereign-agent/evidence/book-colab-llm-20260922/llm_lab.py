"""Put a real language model behind the book's own `Model` seam. No second loop.

Chapter 3 built a loop with one rule: the model *proposes* a tool call, the dispatcher
validates it, the loop appends the observation and asks again, and every attempt is admitted
against a budget. Everything in this module plugs into that loop unchanged. There is exactly
one interface to implement, the `Model` protocol from `model_turn.py`:

    complete(messages, tools, *, timeout, max_output_tokens) -> ModelTurn

Two implementations share it.

`ScriptedModel` replays turns you wrote down, so a lesson runs identically for a learner with
no key, no network and no money to spend. It is not a fake pretending to be live: the replies
are honest data, the tool calls really execute, and the record says `scripted`.

`OpenAIModel` sends the same messages and the same tool schemas to a hosted model through the
`openai` library. The loop cannot tell the two apart, which is the point: when a live run and
a scripted run store different things, the difference is the model's judgment, not two
different programs.

Getting a key in Colab
----------------------
Colab has no `.env` file and no shell that survives between cells. Secrets live in the Secrets
pane (the key icon in the left sidebar) and come back through `google.colab.userdata`.
`resolve_api_key()` looks there first, then in the process environment for a local kernel, and
returns `None` rather than raising. A missing key is an ordinary condition that selects the
scripted path, not an error.
"""

from __future__ import annotations

import json
import os
from dataclasses import dataclass, field
from typing import Any

from sovereign_agent.agent_loop import LoopResult
from sovereign_agent.model_turn import Message, ModelError, ModelTurn, ToolCall

# `gpt-5.1` supports function calling on the chat completions endpoint. One constant, so a
# future rename is a one-line change rather than a hunt through thirty notebooks.
DEFAULT_MODEL = "gpt-5.1"
SECRET_NAME = "OPENAI_API_KEY"


def resolve_api_key() -> str | None:
    """Return an OpenAI key from Colab's Secrets pane, or the environment, or None.

    Never raises and never prints the key.
    """
    try:  # Colab: the Secrets pane, reached through google.colab.userdata.
        from google.colab import userdata  # type: ignore[import-not-found]

        value = userdata.get(SECRET_NAME)
        if value:
            return str(value).strip()
    except Exception:
        # Not on Colab, or the secret is missing, or notebook access for it is off.
        # `userdata` raises several different errors for those cases; one plain `except`
        # covers them all without pretending we can tell them apart here.
        pass
    value = os.environ.get(SECRET_NAME)
    return value.strip() if value else None


def scripted_turn(content: str = "", calls: list[dict[str, Any]] | None = None) -> ModelTurn:
    """Write one authored model reply. Each call is {"name": ..., "arguments": {...}}.

    Call identifiers are minted here, unique within the turn; the loop rejects a reused
    identifier across turns, so `ScriptedModel` prefixes them with the turn number.
    """
    tool_calls = tuple(
        ToolCall(id=f"call-{index}", name=item["name"], arguments=dict(item["arguments"]))
        for index, item in enumerate(calls or (), start=1)
    )
    return ModelTurn(content=content, calls=tool_calls, output_tokens=len(content) // 4 + 1)


@dataclass
class ScriptedModel:
    """Replay authored turns through the book's `Model` protocol.

    When the script runs out, the model stops asking for tools and says so, which ends the
    loop the same way a real model ending its turn would.
    """

    turns: list[ModelTurn]
    source: str = "scripted"
    _step: int = field(default=0, repr=False)

    def complete(
        self,
        messages: list[Message],
        tools: list[Message],
        *,
        timeout: float,
        max_output_tokens: int,
    ) -> ModelTurn:
        if self._step >= len(self.turns):
            return ModelTurn(content="The script has no further turns.", output_tokens=8)
        turn = self.turns[self._step]
        self._step += 1
        calls = tuple(
            ToolCall(
                id=f"scripted-{self._step}-{call.id}", name=call.name, arguments=call.arguments
            )
            for call in turn.calls
        )
        return ModelTurn(turn.content, calls, min(turn.output_tokens, max_output_tokens))


@dataclass
class OpenAIModel:
    """The same protocol, backed by the real API through the `openai` library.

    The loop hands over the tool schemas the dispatcher already generates from Pydantic
    classes, so there is exactly one definition of what a tool accepts. Usage comes back from
    the API's own `usage` object; the loop checks it against the budget it asked for.
    """

    api_key: str
    model: str = DEFAULT_MODEL
    reasoning_effort: str = "low"
    source: str = "live"
    _client: Any = field(default=None, repr=False)

    def __post_init__(self) -> None:
        from openai import OpenAI

        self._client = OpenAI(api_key=self.api_key)

    def complete(
        self,
        messages: list[Message],
        tools: list[Message],
        *,
        timeout: float,
        max_output_tokens: int,
    ) -> ModelTurn:
        request: dict[str, Any] = {
            "model": self.model,
            "messages": messages,
            "max_completion_tokens": max_output_tokens,
            "timeout": max(1.0, timeout),
        }
        if tools:
            request["tools"] = tools
        if self.reasoning_effort:
            request["reasoning_effort"] = self.reasoning_effort
        try:
            response = self._client.chat.completions.create(**request)
        except Exception as error:  # the SDK raises many types; the loop needs one
            raise ModelError("model request failed") from error
        choice = response.choices[0]
        if choice.finish_reason not in {"stop", "tool_calls"}:
            raise ModelError(f"model stopped early: {choice.finish_reason}")
        calls = []
        for index, raw in enumerate(choice.message.tool_calls or ()):
            try:
                arguments = json.loads(raw.function.arguments or "{}")
            except json.JSONDecodeError:
                # A model can emit malformed JSON. Pass an empty mapping through and let the
                # dispatcher's Pydantic validation reject it by the same rule that rejects
                # every other bad argument, rather than crashing here.
                arguments = {}
            if not isinstance(arguments, dict):
                arguments = {}
            calls.append(
                ToolCall(id=raw.id or f"live-{index}", name=raw.function.name, arguments=arguments)
            )
        usage = response.usage
        tokens = int(usage.completion_tokens) if usage is not None else 0
        return ModelTurn(choice.message.content or "", tuple(calls), min(tokens, max_output_tokens))


def build_model(
    turns: list[ModelTurn], *, prefer_live: bool = True, model: str = DEFAULT_MODEL
) -> ScriptedModel | OpenAIModel:
    """Pick the live model when a key is available, otherwise replay the script.

    The return value carries `source`, so nothing downstream has to guess which ran. A key
    without the `openai` package installed also falls back to the script, and says so.
    """
    key = resolve_api_key() if prefer_live else None
    if key:
        try:
            return OpenAIModel(api_key=key, model=model)
        except ImportError:
            print("An API key is set but the `openai` package is not installed;")
            print("run `%pip install openai` and restart the kernel to use the live path.")
    return ScriptedModel(turns)


def tool_trace(result: LoopResult) -> list[dict[str, Any]]:
    """Pair every tool request in a transcript with the observation the loop appended.

    Reading the transcript this way, rather than trusting the final prose, is the Chapter 3
    habit: the observation with the matching `tool_call_id` is the proof that a tool ran.
    """
    observations = {
        message["tool_call_id"]: json.loads(message["content"])
        for message in result.messages
        if message.get("role") == "tool"
    }
    trace = []
    for message in result.messages:
        if message.get("role") != "assistant":
            continue
        for call in message.get("tool_calls", ()):
            function = call["function"]
            observed = observations.get(call["id"], {"ok": False, "error": "no_observation"})
            trace.append(
                {
                    "tool": function["name"],
                    "arguments": json.loads(function["arguments"]),
                    "ok": observed.get("ok"),
                    "result": observed.get("value", observed.get("error")),
                }
            )
    return trace


def describe(result: LoopResult, source: str) -> str:
    """One readable block per run: what stopped the loop, what it spent, what it called."""
    lines = [
        f"source: {source}",
        f"status: {result.status}",
        f"model calls: {result.model_calls}  tool calls: {result.tool_calls}  "
        f"output tokens: {result.output_tokens}",
    ]
    for step in tool_trace(result):
        outcome = "ok" if step["ok"] else f"refused: {step['result']}"
        lines.append(f"  {step['tool']}({json.dumps(step['arguments'])}) -> {outcome}")
    lines.append(f"answer: {result.answer.strip()[:400]}")
    return "\n".join(lines)
