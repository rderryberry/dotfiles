# Posting the approved review

Post only after the user explicitly approves the final draft. Post it as one
review with one API call.

1. Write the payload to a file in the session scratchpad, for example
   `<scratch>/cr-pr-<n>-review.json`:

   ```json
   {
     "commit_id": "<headRefOid from gh pr view>",
     "event": "COMMENT",
     "body": "",
     "comments": [
       {
         "path": "models/ntl_data.py",
         "line": 135,
         "side": "RIGHT",
         "body": "If `labs` is passed here it's ignored – should we add a guard against that combination?"
       },
       {
         "path": "models/ntl_data.py",
         "start_line": 180,
         "start_side": "RIGHT",
         "line": 182,
         "side": "RIGHT",
         "body": "What does `m` stand for? Please give a more informative name.\n\n```suggestion\nin_lab = df[\"lab\"] == lab\n```"
       }
     ]
   }
   ```

   - `event` is `COMMENT`, `APPROVE`, or `REQUEST_CHANGES`. It must be
     `COMMENT` when the PR author is the viewer.
   - `line` / `start_line` are file line numbers on the given side, and must
     fall inside a diff hunk. A suggestion block replaces exactly the lines from
     `start_line` to `line`, and no two suggestions may cover the same line.
   - `commit_id` must be the current head. Re-fetch `headRefOid` just before
     posting. If it changed since the review, tell the user and re-check that
     each anchor still points at the same code.
   - `body` may be empty only when `event` is `COMMENT` and there are inline
     comments.

2. Post it:

   ```sh
   gh api repos/{owner}/{repo}/pulls/{n}/reviews --method POST --input <scratch>/cr-pr-<n>-review.json -q .html_url
   ```

3. If GitHub rejects a comment anchor (HTTP 422, "line must be part of the
   diff"), nothing was posted. Fix the anchor, show the user what moved, and
   ask before retrying.

4. Print the review URL.
