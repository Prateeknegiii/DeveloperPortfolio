# API Summary

## What is a REST API?
A REST API lets programs talk to a server over the internet using normal web requests. I send a request to a URL (an endpoint) with a method like GET, and the server replies with data, usually in JSON format. Each URL points to one resource and every request stands on its own, which makes REST APIs easy to use from tools like curl.]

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

 https://api.github.com/users/prateeknegiii > API/github_profile.json
 

