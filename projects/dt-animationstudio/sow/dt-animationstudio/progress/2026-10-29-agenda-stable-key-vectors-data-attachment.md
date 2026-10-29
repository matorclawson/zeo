# Agenda stable-key vectors — exact data attachment

Created: 2026-10-29 · Last-updated: 2026-10-29 · Status: HANDOVER

sow: dt-animationstudio-SOW-01 / zeoagenda-SOW-01 receiving. New dated attachment in the existing progress lane, replacing only the proposed canonical carrier destination of agenda-notification-key-v1-test-vectors.json; original source blobs unchanged. This is exact historical design data, not an installed API. Payload 1622B SHA256 fb11fd8a59127f59f7eef368a7124c55510d59a9534afb0b053d439e269ca8b8. The UTF8 bytes between the json fence and its closing fence, including their final newline, equal the original JSON blob. Later actual Architect sender-unverified interim ruling is additive and supersedes conflicting authentication assumptions for the interim; full authentication/automatic promise coverage remain unaccepted requirements.

```json
{
  "status": "DESIGN_TEST_VECTORS_NOT_MESSENGER_INTEGRATION",
  "encoding": "compact UTF-8 JSON array, strings only, no whitespace/BOM/newline; lowercase SHA256 hex",
  "vectors": [
    {
      "kind": "due",
      "elements": [
        "agenda/v1",
        "due",
        "todo_001",
        "1",
        "2026-10-31T10:00:00Z"
      ],
      "preimage_utf8": "[\"agenda/v1\",\"due\",\"todo_001\",\"1\",\"2026-10-31T10:00:00Z\"]",
      "preimage_hex": "5b226167656e64612f7631222c22647565222c22746f646f5f303031222c2231222c22323032362d31302d33315431303a30303a30305a225d",
      "key": "agenda-4c6fdd8735906bdc1637d6445131864ace56d7bfc26813978b8bdff8fe413eb7",
      "key_length": 71
    },
    {
      "kind": "overdue15",
      "elements": [
        "agenda/v1",
        "overdue15",
        "batch_001"
      ],
      "preimage_utf8": "[\"agenda/v1\",\"overdue15\",\"batch_001\"]",
      "preimage_hex": "5b226167656e64612f7631222c226f7665726475653135222c2262617463685f303031225d",
      "key": "agenda-4c6ece476d2f29ce2f6b9772435a9abc73fe1a488c95413da4d6a47eb227b879",
      "key_length": 71
    },
    {
      "kind": "daily",
      "elements": [
        "agenda/v1",
        "daily",
        "ducktyper",
        "2026-10-31",
        "batch_002"
      ],
      "preimage_utf8": "[\"agenda/v1\",\"daily\",\"ducktyper\",\"2026-10-31\",\"batch_002\"]",
      "preimage_hex": "5b226167656e64612f7631222c226461696c79222c226475636b7479706572222c22323032362d31302d3331222c2262617463685f303032225d",
      "key": "agenda-1a67d9c289ee9b93b6e69c15746bbfae38a13ceff7b887efe468e41110c2705c",
      "key_length": 71
    }
  ]
}
```
