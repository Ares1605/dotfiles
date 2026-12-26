# AWS session credentials

When AWS access is needed, check credential availability once without printing
values. If missing or expired, immediately invoke `ask_question`; do not search
files or profiles to discover credentials or account context.

Ask one question: "Requesting AWS session for {context}. Select Other and paste
the credentials JSON." Use context already known from the conversation, or
`unknown`; do not run commands to determine it.

The tool requires at least two options. Supply exactly:
- "I'll paste JSON in the next message"
- "Cancel"

Use the tool's built-in Other/write-in input for JSON. Do not invent tool fields
or submit fewer than two options. If the user selects the first option, say
"Paste the credentials JSON here." and wait for their next message without
another tool call. If they cancel, stop. Never treat an option label as credentials.

Expected JSON:

```json
{
  "AccessKeyId": "...",
  "SecretAccessKey": "...",
  "SessionToken": "...",
  "Expiration": "..."
}
```

Check that all four fields are present and nonempty before using the credentials.
Use these credentials for the requested AWS operations, mapping
the first three fields to the corresponding AWS environment variables. Do not
write them to files or repeat them in responses. Request a new session when the
credentials expire. The question input is ordinary chat input, not a masked
password field.
