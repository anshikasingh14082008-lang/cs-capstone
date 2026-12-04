# API Summary

## What is a REST API?
A REST API lets one program request data from another over the web using ordinary HTTP. Each thing (a user, a post) has its own URL, and the request type (GET, POST, etc.) says what to do with it. The server replies with data, usually JSON.

## HTTP status codes observed
- **200 OK**: the request worked and the server returned the data.
- **404 Not Found**: the URL or resource does not exist on the server.

## jq filter used

```
cat API/github_profile.json | jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}'
```

- `cat API/github_profile.json |` sends the saved JSON into jq.
- `jq '...'` runs a filter on that JSON.
- `{ ... }` builds a new object containing only the chosen fields.
- `name: .name` copies the profile name; `.name` means "the name field".
- `repos: .public_repos`, `followers: .followers`, `joined: .created_at` do the same for the other three fields, renaming where needed.
- `jq length` on `sample_posts.json` counts the items in the array (100 posts).
