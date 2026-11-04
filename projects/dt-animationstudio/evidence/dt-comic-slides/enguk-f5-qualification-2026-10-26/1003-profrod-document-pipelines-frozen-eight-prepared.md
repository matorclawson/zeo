---
# sow Comic01 / Studio01; Architect1705 + owner84eba450; ONE three-beat story
id: "1003"
slug: 1003-profrod-document-pipelines
title: Lucy keeps the original
pillar: architecture
description: The damaged original goes in, a confident wrong answer comes out, and the trio catches the inference.
characters: [mator, profrod, quackster]
cta: {placement: outro}
slides: [
  {
    "id": 1,
    "type": "hook",
    "layout": "stack-3",
    "camera": "static",
    "panels": [
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Prof Rod: “The question is damaged.”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-1-1"
          ],
          "title": "The damaged question",
          "caption": "Prof Rod",
          "layout": "sequence",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Original text",
              "kind": "prompt"
            }
          ],
          "edges": [],
          "contextIds": [
            "evidence-1"
          ],
          "steps": [
            {
              "title": "The damaged question",
              "caption": "Prof Rod",
              "focusIds": [
                "evidence-1"
              ],
              "edgeIndexes": [],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-1",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      },
      {
        "characters": [
          {
            "id": "mator",
            "variant": "default",
            "lane": "mid",
            "x": "centre",
            "size": "sm",
            "entrance": "none"
          }
        ],
        "dialogue": [
          {
            "character": "mator",
            "text": "Let’s read it.",
            "type": "speech"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-1-2"
          ],
          "title": "Read the damaged line",
          "caption": "Let’s read it.",
          "layout": "sequence",
          "nodes": [
            {
              "id": "evidence-2",
              "label": "Returned text",
              "kind": "log"
            }
          ],
          "edges": [],
          "contextIds": [
            "evidence-2"
          ],
          "steps": [
            {
              "title": "Read the damaged line",
              "caption": "Let’s read it.",
              "focusIds": [
                "evidence-2"
              ],
              "edgeIndexes": [],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-2",
              "sourceId": "source-2",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      },
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Quackster: “What did she ask?”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-1-3"
          ],
          "title": "What did she ask?",
          "caption": "Quackster",
          "layout": "sequence",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Damaged question",
              "kind": "prompt"
            }
          ],
          "edges": [],
          "contextIds": [
            "evidence-1"
          ],
          "steps": [
            {
              "title": "What did she ask?",
              "caption": "Quackster",
              "focusIds": [
                "evidence-1"
              ],
              "edgeIndexes": [],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-3",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      }
    ]
  },
  {
    "id": 2,
    "type": "explainer",
    "layout": "stack-3",
    "camera": "static",
    "panels": [
      {
        "characters": [
          {
            "id": "mator",
            "variant": "default",
            "lane": "mid",
            "x": "centre",
            "size": "sm",
            "entrance": "none"
          }
        ],
        "dialogue": [
          {
            "character": "mator",
            "text": "Legible.",
            "type": "speech"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-2-1"
          ],
          "title": "A fluent wrong question",
          "caption": "Legible.",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Original text",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Answer excerpt",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "A fluent wrong question",
              "caption": "Legible.",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-4",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-4",
              "quote": "¿Te gusta XQUX?",
              "content": "¿Te gusta XQUX?",
              "status": "observed-result"
            }
          ]
        },
        "background": {
          "variant": "lab",
          "worldProps": {
            "spatial": {
              "version": 1,
              "reference": "neutral-standing-character",
              "objects": []
            }
          }
        },
        "evidencePresentation": "mobile"
      },
      {
        "characters": [],
        "dialogue": [],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-2-2"
          ],
          "title": "The same misunderstanding",
          "caption": "Two prompts. The same misunderstanding.",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "First answer excerpt",
              "kind": "client"
            },
            {
              "id": "evidence-2",
              "label": "Second answer",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "The same misunderstanding",
              "caption": "Two prompts. The same misunderstanding.",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-5",
              "quote": "¿Te gusta XQUX?",
              "content": "¿Te gusta XQUX?",
              "status": "observed-result"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-5",
              "quote": "¿Te gusta XQUX?",
              "content": "¿Te gusta XQUX?",
              "status": "observed-result"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      },
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "“Wrong.” “An inference.”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-2-3"
          ],
          "title": "An inference",
          "caption": "Quackster, then Prof Rod",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Original text",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Proposed question",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "An inference",
              "caption": "Quackster, then Prof Rod",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-6",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-6",
              "quote": "¿Te gusta XQUX?",
              "content": "¿Te gusta XQUX?",
              "status": "observed-result"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      }
    ]
  },
  {
    "id": 3,
    "type": "explainer",
    "layout": "split-h",
    "camera": "static",
    "panels": [
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Prof Rod: “A plausible reading.”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-3-1"
          ],
          "title": "A plausible reading",
          "caption": "A plausible reading.",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Original text",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Opus 5.5 answer",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "A plausible reading",
              "caption": "A plausible reading.",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-7",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-7",
              "quote": "¿Qué te gusta más?",
              "content": "¿Qué te gusta más?",
              "status": "observed-result"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      },
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Quackster: “Which tense?”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-3-2"
          ],
          "title": "Which tense?",
          "caption": "Possible readings",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Possible reading: past",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Possible reading: present",
              "kind": "prompt"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "Which tense?",
              "caption": "Possible readings",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-8",
              "quote": "¿Qué te gustó más?",
              "content": "¿Qué te gustó más?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-8",
              "quote": "¿Qué te gusta más?",
              "content": "¿Qué te gusta más?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      }
    ]
  },
  {
    "id": 4,
    "type": "explainer",
    "layout": "split-h",
    "camera": "static",
    "panels": [
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Mator: “One small example.”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-3-3"
          ],
          "title": "One small example",
          "caption": "Classroom attempts, not a benchmark.",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Original text",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Plausible recovery",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "One small example",
              "caption": "Classroom attempts, not a benchmark.",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-9",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-9",
              "quote": "¿Qué te gusta más?",
              "content": "¿Qué te gusta más?",
              "status": "observed-result"
            }
          ]
        },
        "background": {
          "variant": "lab",
          "worldProps": {
            "spatial": {
              "version": 1,
              "reference": "neutral-standing-character",
              "objects": []
            }
          }
        },
        "evidencePresentation": "mobile"
      },
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Mator: “First, a crop.”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-4-1"
          ],
          "title": "First, a crop.",
          "caption": "Illustration: invented numbers",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Page heading",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Product B crop",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "First, a crop.",
              "caption": "Illustration: invented numbers",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-10",
              "quote": "Sales by product and market",
              "content": "Sales by product and market",
              "status": "illustrative-example"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-10",
              "quote": "Germany 34%\nBrazil 27%\nJapan 21%\nCanada 18%",
              "content": "Germany 34%\nBrazil 27%\nJapan 21%\nCanada 18%",
              "status": "illustrative-example"
            }
          ]
        },
        "background": {
          "variant": "lab",
          "worldProps": {
            "spatial": {
              "version": 1,
              "reference": "neutral-standing-character",
              "objects": []
            }
          }
        },
        "evidencePresentation": "mobile"
      }
    ]
  },
  {
    "id": 5,
    "type": "explainer",
    "layout": "split-h",
    "camera": "static",
    "panels": [
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Quackster: “Now the whole page?”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-4-2"
          ],
          "title": "Now the whole page?",
          "caption": "Illustration: invented numbers",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Whole-page input",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Requested product",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "Now the whole page?",
              "caption": "Illustration: invented numbers",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-11",
              "quote": "Sales by product and market",
              "content": "Sales by product and market",
              "status": "illustrative-example"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-11",
              "quote": "Product B",
              "content": "Product B",
              "status": "illustrative-example"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      },
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Prof Rod: “It worked here.”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-4-3"
          ],
          "title": "It worked here.",
          "caption": "Illustration: invented numbers",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Product B chart values",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Matching table values",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "It worked here.",
              "caption": "Illustration: invented numbers",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-12",
              "quote": "Germany 34%\nBrazil 27%\nJapan 21%\nCanada 18%",
              "content": "Germany 34%\nBrazil 27%\nJapan 21%\nCanada 18%",
              "status": "illustrative-example"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-12",
              "quote": "Germany 34%\nBrazil 27%\nJapan 21%\nCanada 18%",
              "content": "Germany 34%\nBrazil 27%\nJapan 21%\nCanada 18%",
              "status": "illustrative-example"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      }
    ]
  },
  {
    "id": 6,
    "type": "explainer",
    "layout": "stack-3",
    "camera": "static",
    "panels": [
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Prof Rod: “Keep both.”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-5-1"
          ],
          "title": "Keep both.",
          "caption": "Keep both.",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Original text",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Proposed correction",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "Keep both.",
              "caption": "Keep both.",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-13",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-13",
              "quote": "¿Qué te gusta más?",
              "content": "¿Qué te gusta más?",
              "status": "observed-result"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      },
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Quackster: “Needs review.”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-5-2"
          ],
          "title": "Needs review.",
          "caption": "Ambiguous: needs review",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Proposed correction",
              "kind": "client"
            },
            {
              "id": "evidence-2",
              "label": "Review flag",
              "kind": "gate"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "Needs review.",
              "caption": "Ambiguous: needs review",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-14",
              "quote": "¿Qué te gusta más?",
              "content": "¿Qué te gusta más?",
              "status": "observed-result"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-14",
              "quote": "Ambiguous: needs review",
              "content": "Ambiguous: needs review",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      },
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Mator: “Don’t erase the source.”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-5-3"
          ],
          "title": "Don’t erase the source.",
          "caption": "Keep both.",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Original text",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Proposed correction",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "Don’t erase the source.",
              "caption": "Keep both.",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-15",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-15",
              "quote": "¿Qué te gusta más?",
              "content": "¿Qué te gusta más?",
              "status": "observed-result"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      }
    ]
  },
  {
    "id": 7,
    "type": "explainer",
    "layout": "single",
    "camera": "static",
    "panels": [
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Mator: “Speed still matters.”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-6-1"
          ],
          "title": "Speed still matters.",
          "caption": "Astra, this classroom attempt",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Single-sentence task",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Observed wait",
              "kind": "log"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "Speed still matters.",
              "caption": "Astra, this classroom attempt",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-16",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-16",
              "quote": "Almost 10 s",
              "content": "Almost 10 s",
              "status": "observed-result"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      }
    ]
  },
  {
    "id": 8,
    "type": "cta",
    "layout": "split-h",
    "camera": "static",
    "panels": [
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Quackster: “Can this step go?”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-6-2"
          ],
          "title": "Can this step go?",
          "caption": "Can this step go?",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Set aside",
              "kind": "tool"
            },
            {
              "id": "evidence-2",
              "label": "Original text",
              "kind": "prompt"
            },
            {
              "id": "evidence-3",
              "label": "Proposed correction",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            },
            {
              "from": "evidence-2",
              "to": "evidence-3",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2",
            "evidence-3"
          ],
          "steps": [
            {
              "title": "Can this step go?",
              "caption": "Can this step go?",
              "focusIds": [
                "evidence-1",
                "evidence-2",
                "evidence-3"
              ],
              "edgeIndexes": [
                0,
                1
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-17",
              "quote": "unused crop frame",
              "content": "unused crop frame",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-17",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-3",
              "sourceId": "source-17",
              "quote": "¿Qué te gusta más?",
              "content": "¿Qué te gusta más?",
              "status": "observed-result"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      },
      {
        "characters": [],
        "dialogue": [
          {
            "character": "caption",
            "text": "Prof Rod: “What still earns its place?”",
            "type": "caption",
            "contentRole": "utterance"
          }
        ],
        "explanation": {
          "sourceCommit": "d85d895eb4f75c5efb8e0bc86910338f5cc90116",
          "relationshipIds": [
            "thought-6-3"
          ],
          "title": "What still earns its place?",
          "caption": "Ambiguous: needs review",
          "layout": "comparison",
          "nodes": [
            {
              "id": "evidence-1",
              "label": "Original text",
              "kind": "prompt"
            },
            {
              "id": "evidence-2",
              "label": "Proposed correction",
              "kind": "client"
            }
          ],
          "edges": [
            {
              "from": "evidence-1",
              "to": "evidence-2",
              "label": ""
            }
          ],
          "contextIds": [
            "evidence-1",
            "evidence-2"
          ],
          "steps": [
            {
              "title": "What still earns its place?",
              "caption": "Ambiguous: needs review",
              "focusIds": [
                "evidence-1",
                "evidence-2"
              ],
              "edgeIndexes": [
                0
              ],
              "framing": "whole"
            }
          ],
          "staticStep": 0,
          "evidence": [
            {
              "nodeId": "evidence-1",
              "sourceId": "source-18",
              "quote": "XQUX te gustX mks?",
              "content": "XQUX te gustX mks?",
              "status": "source-quotation",
              "sourceQuotationLabel": "omit-redundant"
            },
            {
              "nodeId": "evidence-2",
              "sourceId": "source-18",
              "quote": "¿Qué te gusta más?",
              "content": "¿Qué te gusta más?",
              "status": "observed-result"
            }
          ]
        },
        "background": {
          "variant": "lab"
        },
        "evidencePresentation": "mobile"
      }
    ]
  }
]
---
Thought6 selected native source: eight content pages, eighteen panels.
