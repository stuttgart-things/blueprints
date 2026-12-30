"""Fake model with the chat API of OpenAI, for the smoke tests.

Replies with fixed text that depends on the system prompt. The last reply also
says which parts of the input arrived.
"""

import http.server
import json


def reply(text):
    if "NOJSON" in text:
        return "sorry, no idea"
    if "determine what kubectl commands" in text:
        return '```json\n[{"operation": "get", "resourceKind": "nodes", "namespace": "", "description": "list"}]\n```'
    if "scope description" in text:
        return "SCOPE: check nodes"
    seen = [w for w in ("REPORT", "SCOPE: check nodes", "## Context file", "Error querying nodes") if w in text]
    return "ANALYSIS of " + ", ".join(seen)


class Handler(http.server.BaseHTTPRequestHandler):
    def do_POST(self):
        request = json.loads(self.rfile.read(int(self.headers["content-length"])))
        text = reply(json.dumps(request["messages"]))
        head = {"id": "x", "created": 1, "model": request["model"]}
        usage = {"prompt_tokens": 1, "completion_tokens": 1, "total_tokens": 2}
        if request.get("stream"):
            kind = "text/event-stream"
            chunks = [
                {"choices": [{"index": 0, "delta": {"role": "assistant", "content": text}, "finish_reason": None}]},
                {"choices": [{"index": 0, "delta": {}, "finish_reason": "stop"}]},
                {"choices": [], "usage": usage},
            ]
            data = "".join(
                "data: " + json.dumps({**head, "object": "chat.completion.chunk", **c}) + "\n\n" for c in chunks
            )
            data += "data: [DONE]\n\n"
        else:
            kind = "application/json"
            message = {"role": "assistant", "content": text}
            choices = [{"index": 0, "message": message, "finish_reason": "stop"}]
            data = json.dumps({**head, "object": "chat.completion", "choices": choices, "usage": usage})
        self.send_response(200)
        self.send_header("content-type", kind)
        self.send_header("content-length", str(len(data.encode())))
        self.end_headers()
        self.wfile.write(data.encode())


http.server.ThreadingHTTPServer(("", 8080), Handler).serve_forever()
