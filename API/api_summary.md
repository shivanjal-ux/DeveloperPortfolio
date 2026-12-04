# API Interaction Summary

## What is a REST API?

A REST API allows applications to communicate using
HTTP requests. It helps developers retrieve and
exchange data in formats such as JSON.

## HTTP Status Codes

| Status Code | Meaning |
|---|---|
| 200 | Request successful |
| 404 | Resource not found |

## jq Filter Used

{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}

- name: Extracts the user's name.
- repos: Extracts the number of public repositories.
- followers: Extracts the number of followers.
- joined: Extracts the account creation date.

## Tools Used

- curl: Fetches data from an API.
- jq: Processes JSON data.

## APIs Used

- GitHub REST API
- JSONPlaceholder API

## Conclusion

This exercise helped me understand REST APIs,
HTTP status codes and JSON data processing.
