# REST API & JSON Data Analysis Summary

**Author:** Shubham Yadav | **Roll No:** 2601060202 | **GitHub:** shubhamxxpp

## 1. What is a REST API?

A REST (Representational State Transfer) API is an architectural style for web services that enables software applications to exchange data over standard HTTP protocols. Clients send requests to specific resource URLs (endpoints) using methods like `GET` or `POST`, and servers return structured, machine-readable responses, most commonly in JSON format.

## 2. HTTP Status Codes Observed

* **200 OK:** Indicates that the HTTP `GET` request succeeded and the server returned the requested JSON payload (such as the GitHub user object or the 100-item JSONPlaceholder posts array) without errors.
* **404 Not Found:** Indicates that the server could not locate the requested endpoint or resource, for example querying a nonexistent GitHub username (`https://api.github.com/users/invalid_user_99999`) or a mistyped URL path.

## 3. Explanation of the `jq` Filter Expression

Command executed:

```bash
jq '{name: .name, login: .login, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json
```

* **`{ ... }` (Object Construction):** Creates a brand-new, compact JSON object containing only the key-value pairs specified inside the braces, discarding unneeded metadata fields.
* **`name: .name` & `login: .login`:** Extracts the user display name and username string from the GitHub API response.
* **`repos: .public_repos`:** Reads the integer count `public_repos` and renames the output key to `"repos"`.
* **`followers: .followers`:** Extracts the followers count into `"followers"`.
* **`joined: .created_at`:** Extracts the ISO-8601 account creation timestamp `.created_at` and renames the key to `"joined"`.
