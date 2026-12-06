# API Summary

## What is a REST API?
[Write 2-3 sentences in YOUR OWN words. Cover: it lets programs talk to a server over HTTP, you request a URL (endpoint) with a method like GET, and the server replies with data, usually JSON.]

## HTTP Status Codes Observed
- **200 OK**: the request succeeded and the server returned the data.
- **404 Not Found**: the requested resource or URL does not exist on the server.

(Optional proof: `curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/prateeknegiii` prints 200.)

## jq Filter Used
```
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

| Part | What it does |
|------|--------------|
| `cat API/github_profile.json` | Prints the saved JSON file |
| pipe (the vertical bar) | Sends that output into jq |
| `jq '...'` | Runs a filter on the JSON |
| `{ ... }` | Builds a new JSON object with only the fields we want |
| `name:.name` | Takes the `name` field and keeps the key `name` |
| `repos:.public_repos` | Takes `public_repos` and renames it `repos` |
| `followers:.followers` | Takes the follower count |
| `joined:.created_at` | Takes the account creation date, renamed `joined` |

`jq length` on the posts file counts the items in the top-level array (100 posts).
