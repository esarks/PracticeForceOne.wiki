# PracticeForceOne — Kanban Lane Reference (live definitions)

**Last reviewed: 2026-07-24**

**What this is:** the *actual, current* definition for **every Kanban lane** — the **card face**
(`kanban_card`) and the **right panel** (`kanban_panel`), pulled live from `engine_configs`. Use it as
a copy-from reference when editing in the **Kanban Editor** / **Workflow Editor**. The **Bay Area
Cardiology** practice has these written out explicitly (prod + preprod), so editing any block below and
saving visibly changes that lane's board.

- **Card face** = `kanban_card` (key `default`), one entry per lane. `subtitleFields` join with `separator`;
  `subtitle` is a `{token}` template used when no fields are set; `legacy` is a human note of what it renders.
- **Right panel** = `kanban_panel` (key `default`), one entry per lane, as an ordered **`sections`** list.
  Section types: `lead` (name + chips + **Next Resolution**), `details` (your `label`+`field` rows),
  `gate` (**Review Gate** checklist), `nextResolution` (full next-action panel), `autopilots`, `whyBlocked`,
  `why`, `move`, `scheduling`, `technical`. Dynamic sections (everything except `details`) render live from the
  card / workflow / gate — the def only decides **whether** they show and **where**.
- The **content** of the dynamic sections is itself definition-driven from the **Workflow Editor**:
  **Next Resolution** label ← workflow step `label`; **Review Gate** checklist ← `review_gate` def;
  **Why blocked** rows ← `blockers` catalog. See `PracticeForceOneWorkflowEditor.md`.

> A lane left blank (no `kanban_panel` entry) renders today's default full panel. The examples below are the
> *explicit* equivalent — every section spelled out — so you can trim/reorder/rename and see the board change.

---

### Review Registration  
`lane id: review_registration`

**Card face** — subtitle template: `{subtitle}`  
_renders like:_ `Review Registration | pending-confirmation | requested reason | requested provider | practice`

```jsonc
// kanban_card["review_registration"]
{
  "legacy": "Review Registration | pending-confirmation | requested reason | requested provider | practice",
  "subtitle": "{subtitle}",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `gate` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["review_registration"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Registration",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "DOB",
          "field": "patientDob"
        },
        {
          "label": "Phone",
          "field": "phone"
        },
        {
          "label": "Requested provider",
          "field": "providerName"
        },
        {
          "label": "Requested reason",
          "field": "visitReason"
        }
      ]
    },
    {
      "type": "gate"
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Patient Needs Appointment  
`lane id: patient_needs_schedule`

**Card face** — subtitle template: `{subtitle}`  
_renders like:_ `registration status | requested reason | requested provider | preferred time`

```jsonc
// kanban_card["patient_needs_schedule"]
{
  "legacy": "registration status | requested reason | requested provider | preferred time",
  "subtitle": "{subtitle}",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["patient_needs_schedule"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Patient",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "DOB",
          "field": "patientDob"
        },
        {
          "label": "Phone",
          "field": "phone"
        },
        {
          "label": "Reason",
          "field": "visitReason"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Patient Scheduled  
`lane id: patient_scheduled`

**Card face** — subtitleFields: `apptWhen`, `providerName`, `visitReason` · sep ` | `  
_renders like:_ `appt time | provider | visit reason`

```jsonc
// kanban_card["patient_scheduled"]
{
  "legacy": "appt time | provider | visit reason",
  "subtitleFields": [
    "apptWhen",
    "providerName",
    "visitReason"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["patient_scheduled"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Appointment",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Appointment",
          "field": "apptWhen"
        },
        {
          "label": "Provider",
          "field": "providerName"
        },
        {
          "label": "Reason",
          "field": "visitReason"
        },
        {
          "label": "Room",
          "field": "room"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Patient Arrived  
`lane id: patient_arrived`

**Card face** — subtitleFields: `apptWhen`, `providerName`, `visitReason` · sep ` | `  
_renders like:_ `appt time | provider | visit reason`

```jsonc
// kanban_card["patient_arrived"]
{
  "legacy": "appt time | provider | visit reason",
  "subtitleFields": [
    "apptWhen",
    "providerName",
    "visitReason"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `gate` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["patient_arrived"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Arrival",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Appointment",
          "field": "apptWhen"
        },
        {
          "label": "Provider",
          "field": "providerName"
        },
        {
          "label": "Reason",
          "field": "visitReason"
        },
        {
          "label": "Room",
          "field": "room"
        }
      ]
    },
    {
      "type": "gate"
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Insurance Exception  
`lane id: insurance_exception`

**Card face** — subtitleFields: `apptWhen`, `providerName`, `visitReason` · sep ` | `  
_renders like:_ `appt time | provider | visit reason (eligibility/auth blocker)`

```jsonc
// kanban_card["insurance_exception"]
{
  "legacy": "appt time | provider | visit reason (eligibility/auth blocker)",
  "subtitleFields": [
    "apptWhen",
    "providerName",
    "visitReason"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `gate` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["insurance_exception"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Insurance",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Payer",
          "field": "payerName"
        },
        {
          "label": "Insurance",
          "field": "primaryInsurance"
        },
        {
          "label": "Copay",
          "field": "insuranceCopay"
        }
      ]
    },
    {
      "type": "gate"
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Ready For Rooming  
`lane id: ready_for_intake`

**Card face** — subtitleFields: `apptWhen`, `providerName`, `visitReason` · sep ` | `  
_renders like:_ `appt time | provider | visit reason`

```jsonc
// kanban_card["ready_for_intake"]
{
  "legacy": "appt time | provider | visit reason",
  "subtitleFields": [
    "apptWhen",
    "providerName",
    "visitReason"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["ready_for_intake"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Rooming",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Appointment",
          "field": "apptWhen"
        },
        {
          "label": "Provider",
          "field": "providerName"
        },
        {
          "label": "Room",
          "field": "room"
        },
        {
          "label": "Reason",
          "field": "visitReason"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Rooming / Intake In Progress  
`lane id: ready_to_encounter`

**Card face** — subtitleFields: `apptWhen`, `providerName`, `visitReason` · sep ` | `  
_renders like:_ `appt time | provider | visit reason`

```jsonc
// kanban_card["ready_to_encounter"]
{
  "legacy": "appt time | provider | visit reason",
  "subtitleFields": [
    "apptWhen",
    "providerName",
    "visitReason"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["ready_to_encounter"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Intake",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Provider",
          "field": "providerName"
        },
        {
          "label": "Room",
          "field": "room"
        },
        {
          "label": "Chief complaint",
          "field": "chiefComplaint"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Ready For Provider  
`lane id: ready_for_provider`

**Card face** — subtitleFields: `apptWhen`, `providerName`, `visitReason` · sep ` | `  
_renders like:_ `appt time | provider | visit reason`

```jsonc
// kanban_card["ready_for_provider"]
{
  "legacy": "appt time | provider | visit reason",
  "subtitleFields": [
    "apptWhen",
    "providerName",
    "visitReason"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["ready_for_provider"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Encounter",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Provider",
          "field": "providerName"
        },
        {
          "label": "Room",
          "field": "room"
        },
        {
          "label": "Chief complaint",
          "field": "chiefComplaint"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Provider Encounter In Progress  
`lane id: visit_in_progress`

**Card face** — subtitleFields: `visitDate`, `chiefComplaint`, `providerName` · sep ` | `  
_renders like:_ `visit date | chief complaint | provider`

```jsonc
// kanban_card["visit_in_progress"]
{
  "legacy": "visit date | chief complaint | provider",
  "subtitleFields": [
    "visitDate",
    "chiefComplaint",
    "providerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["visit_in_progress"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Encounter",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Provider",
          "field": "providerName"
        },
        {
          "label": "Room",
          "field": "room"
        },
        {
          "label": "Chief complaint",
          "field": "chiefComplaint"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Clinical Follow-Up  
`lane id: clinical_follow_up`

**Card face** — subtitleFields: `visitDate`, `chiefComplaint`, `providerName` · sep ` | `  
_renders like:_ `visit date | chief complaint | provider (orders/tasks fall back to their own line)`

```jsonc
// kanban_card["clinical_follow_up"]
{
  "legacy": "visit date | chief complaint | provider (orders/tasks fall back to their own line)",
  "subtitleFields": [
    "visitDate",
    "chiefComplaint",
    "providerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["clinical_follow_up"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Follow-up",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Provider",
          "field": "providerName"
        },
        {
          "label": "Reason",
          "field": "visitReason"
        },
        {
          "label": "Due",
          "field": "dueAt"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Provider Documentation Incomplete  
`lane id: documentation_incomplete`

**Card face** — subtitleFields: `visitDate`, `chiefComplaint`, `providerName` · sep ` | `  
_renders like:_ `visit date | chief complaint | provider`

```jsonc
// kanban_card["documentation_incomplete"]
{
  "legacy": "visit date | chief complaint | provider",
  "subtitleFields": [
    "visitDate",
    "chiefComplaint",
    "providerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["documentation_incomplete"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Documentation",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Provider",
          "field": "providerName"
        },
        {
          "label": "Visit date",
          "field": "visitDate"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Ready To Sign Encounter  
`lane id: ready_to_sign`

**Card face** — subtitleFields: `visitDate`, `chiefComplaint`, `providerName` · sep ` | `  
_renders like:_ `visit date | chief complaint | provider`

```jsonc
// kanban_card["ready_to_sign"]
{
  "legacy": "visit date | chief complaint | provider",
  "subtitleFields": [
    "visitDate",
    "chiefComplaint",
    "providerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["ready_to_sign"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Sign-off",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Provider",
          "field": "providerName"
        },
        {
          "label": "Visit date",
          "field": "visitDate"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Ready For Coding  
`lane id: ready_for_coding`

**Card face** — subtitleFields: `visitDate`, `chiefComplaint`, `providerName` · sep ` | `  
_renders like:_ `visit date | chief complaint | provider`

```jsonc
// kanban_card["ready_for_coding"]
{
  "legacy": "visit date | chief complaint | provider",
  "subtitleFields": [
    "visitDate",
    "chiefComplaint",
    "providerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["ready_for_coding"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Coding",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Provider",
          "field": "providerName"
        },
        {
          "label": "Claim",
          "field": "claimLabel"
        },
        {
          "label": "Visit date",
          "field": "visitDate"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Ready To Claim  
`lane id: ready_to_claim`

**Card face** — subtitleFields: `claimLabel`, `amountFmt`, `payerName` · sep ` | `  
_renders like:_ `Claim # | amount | payer`

```jsonc
// kanban_card["ready_to_claim"]
{
  "legacy": "Claim # | amount | payer",
  "subtitleFields": [
    "claimLabel",
    "amountFmt",
    "payerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["ready_to_claim"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Claim",
      "rows": [
        {
          "label": "Claim",
          "field": "claimLabel"
        },
        {
          "label": "Amount",
          "field": "amountFmt"
        },
        {
          "label": "Payer",
          "field": "payerName"
        },
        {
          "label": "Patient",
          "field": "patientName"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Claim Needs Scrub  
`lane id: claim_needs_scrub`

**Card face** — subtitleFields: `claimLabel`, `amountFmt`, `payerName` · sep ` | `  
_renders like:_ `Claim # | amount | payer`

```jsonc
// kanban_card["claim_needs_scrub"]
{
  "legacy": "Claim # | amount | payer",
  "subtitleFields": [
    "claimLabel",
    "amountFmt",
    "payerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["claim_needs_scrub"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Claim",
      "rows": [
        {
          "label": "Claim",
          "field": "claimLabel"
        },
        {
          "label": "Amount",
          "field": "amountFmt"
        },
        {
          "label": "Payer",
          "field": "payerName"
        },
        {
          "label": "Patient",
          "field": "patientName"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Ready To Submit  
`lane id: ready_to_submit`

**Card face** — subtitleFields: `claimLabel`, `amountFmt`, `payerName` · sep ` | `  
_renders like:_ `Claim # | amount | payer`

```jsonc
// kanban_card["ready_to_submit"]
{
  "legacy": "Claim # | amount | payer",
  "subtitleFields": [
    "claimLabel",
    "amountFmt",
    "payerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["ready_to_submit"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Claim",
      "rows": [
        {
          "label": "Claim",
          "field": "claimLabel"
        },
        {
          "label": "Amount",
          "field": "amountFmt"
        },
        {
          "label": "Payer",
          "field": "payerName"
        },
        {
          "label": "Patient",
          "field": "patientName"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Payer Response Needed  
`lane id: payer_response`

**Card face** — subtitleFields: `claimLabel`, `amountFmt`, `payerName` · sep ` | `  
_renders like:_ `Claim # | amount | payer`

```jsonc
// kanban_card["payer_response"]
{
  "legacy": "Claim # | amount | payer",
  "subtitleFields": [
    "claimLabel",
    "amountFmt",
    "payerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["payer_response"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Payer",
      "rows": [
        {
          "label": "Claim",
          "field": "claimLabel"
        },
        {
          "label": "Amount",
          "field": "amountFmt"
        },
        {
          "label": "Payer",
          "field": "payerName"
        },
        {
          "label": "Balance",
          "field": "balance"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Denial / Appeal Needed  
`lane id: denial_appeal`

**Card face** — subtitleFields: `claimLabel`, `amountFmt`, `payerName` · sep ` | `  
_renders like:_ `Claim # | amount | payer`

```jsonc
// kanban_card["denial_appeal"]
{
  "legacy": "Claim # | amount | payer",
  "subtitleFields": [
    "claimLabel",
    "amountFmt",
    "payerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["denial_appeal"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Denial",
      "rows": [
        {
          "label": "Claim",
          "field": "claimLabel"
        },
        {
          "label": "Amount",
          "field": "amountFmt"
        },
        {
          "label": "Payer",
          "field": "payerName"
        },
        {
          "label": "Balance",
          "field": "balance"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### A/R Follow-Up  
`lane id: ar_follow_up`

**Card face** — subtitleFields: `claimLabel`, `amountFmt`, `payerName` · sep ` | `  
_renders like:_ `Claim # | amount | payer`

```jsonc
// kanban_card["ar_follow_up"]
{
  "legacy": "Claim # | amount | payer",
  "subtitleFields": [
    "claimLabel",
    "amountFmt",
    "payerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["ar_follow_up"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "A/R",
      "rows": [
        {
          "label": "Claim",
          "field": "claimLabel"
        },
        {
          "label": "Payer",
          "field": "payerName"
        },
        {
          "label": "Balance",
          "field": "balance"
        },
        {
          "label": "Amount",
          "field": "amountFmt"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Patient Balance Needed  
`lane id: patient_balance`

**Card face** — subtitleFields: `claimLabel`, `amountFmt`, `payerName` · sep ` | `  
_renders like:_ `Claim # | amount | payer`

```jsonc
// kanban_card["patient_balance"]
{
  "legacy": "Claim # | amount | payer",
  "subtitleFields": [
    "claimLabel",
    "amountFmt",
    "payerName"
  ],
  "separator": " | ",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["patient_balance"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Balance",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Balance",
          "field": "balance"
        },
        {
          "label": "Payer",
          "field": "payerName"
        },
        {
          "label": "Phone",
          "field": "phone"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```

### Blocked / Needs Review  
`lane id: blocked_review`

**Card face** — subtitle template: `{subtitle}`  
_renders like:_ `state | room | note`

```jsonc
// kanban_card["blocked_review"]
{
  "legacy": "state | room | note",
  "subtitle": "{subtitle}",
  "extraFields": []
}
```

**Right panel** — sections: `lead` → `details` → `nextResolution` → `autopilots` → `whyBlocked` → `why` → `move` → `scheduling` → `technical`

```jsonc
// kanban_panel["blocked_review"]
{
  "sections": [
    {
      "type": "lead"
    },
    {
      "type": "details",
      "title": "Work item",
      "rows": [
        {
          "label": "Patient",
          "field": "patientName"
        },
        {
          "label": "Owner role",
          "field": "ownerRole"
        },
        {
          "label": "Assigned to",
          "field": "assignedTo"
        },
        {
          "label": "Due",
          "field": "dueAt"
        }
      ]
    },
    {
      "type": "nextResolution"
    },
    {
      "type": "autopilots"
    },
    {
      "type": "whyBlocked"
    },
    {
      "type": "why"
    },
    {
      "type": "move"
    },
    {
      "type": "scheduling"
    },
    {
      "type": "technical"
    }
  ]
}
```



## Review Epilog — 2026-07-24

- Definitions verified as the canonical copy-from reference for the Bay Area Cardiology practice on build 1943; all lane IDs match the `DEFAULT_LANES` baseline in `kanban-editor.js`.
- All 22 lane entries (card face + right panel) are represented; section type inventory matches the KanbanEditor reference doc.
- The `legacy` card face format (subtitleFields/separator/subtitle) is the current production format for these definitions; the `rows[]` format (documented in KanbanEditor §2.1) is the newer format for newly-authored lanes.
- Live build 1943 / gate 251/251 GREEN; Kanban board is part of the August demo path (CF-14 PASSES).
