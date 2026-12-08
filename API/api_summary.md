# API Interaction Summary

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) allows different applications to communicate with each other over the internet using HTTP requests. It helps applications exchange data in formats such as JSON.

## 2. HTTP Status Codes

- **200 OK:** The request was successful, and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 3. GitHub API Interaction

The GitHub REST API was used to retrieve public profile information.

Command used:

```bash
curl https://api.github.com/users/krishbhambhu44 > API/github_profile.json
```

The `jq` command was used to extract selected information:

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
```

### Extracted Information

- GitHub name
- Number of public repositories
- Number of followers
- Account creation date

## 4. JSONPlaceholder API Interaction

The JSONPlaceholder API was used to retrieve sample post data.

Command used:

```bash
curl https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
```

The following command counted the total number of posts:

```bash
jq length API/sample_posts.json
```

**Result:** 100 posts were retrieved successfully.

## 5. Understanding jq Filters

- `name:.name` extracts the GitHub user's name.
- `repos:.public_repos` extracts the number of public repositories.
- `followers:.followers` extracts the follower count.
- `joined:.created_at` extracts the account creation date.
- `jq length` counts the number of elements in a JSON array.

## 6. Conclusion

Both APIs were accessed successfully using curl. The received JSON data was stored in files and processed using jq to extract useful information.