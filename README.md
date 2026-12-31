# New Inquiry Handler

An n8n workflow for a small service business. When a customer fills in a form, it saves the inquiry, sends a thank-you email, and alerts the team if the request is urgent.

![Workflow](workflow.png)

## The problem

Inquiries that arrive by phone, chat or paper are easy to lose, and urgent ones can wait behind routine ones. This workflow records every inquiry and makes sure urgent requests reach the team.

## How it works

| Step | Runs for | What it does |
|---|---|---|
| Save inquiry | Every inquiry | Adds a row to PostgreSQL |
| Is it urgent? | Every inquiry | Checks whether the service is "Maintenance" |
| Alert team | Urgent only | Emails the team. Reply goes straight to the customer |
| Thank customer | Every inquiry | Confirms that the request was received |

Saving is placed first, so the customer's details are kept even if an email fails to send.

## Bugs found while building

| Bug | Cause | Fix |
|---|---|---|
| Urgent customers never got a thank-you email | It was connected to the "not urgent" path only | Connected it directly to the form |
| The team alert was addressed to the customer | "To" used the form's email field. Testing with one address for both roles hid it | Set a fixed team address |
| Blank messages were saved as empty text | The form sends `""`, not `NULL` | Used `{{ $json.message \|\| null }}` and repaired the old row |

## Known limits

- The form checks that an email looks valid, not that it belongs to the customer. A mistyped address is still accepted
- There is no phone field yet, so a wrong email means the team can't reach the customer
- There is no spam protection on the form

## Run it yourself

1. Import `workflow.json` into n8n
2. Create the table with the first statement in `queries.sql`
3. Add your own SMTP and PostgreSQL credentials
4. Replace `sender@example.com` and `team@example.com` with your own addresses
5. Submit the form once with "Maintenance" and once with "Refill", using a different address for the customer and the team

## Built with

n8n (self-hosted in Docker), SMTP email, PostgreSQL
