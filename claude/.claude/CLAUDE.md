# Installing packages

- Install Python packages with `mamba install -c conda-forge`, never pip. Use conda-forge whenever a package is available there.

# Git commits

- Commit and push only when I ask. Work on a new branch, not the default branch.
- Split work into a series of short, well-scoped, atomic commits, each with a short descriptive message.
- Author commits as `Richard Derryberry <richardtderryberry@gmail.com>`.
- Never commit Jupyter `.ipynb` files. Commit notebooks as Jupytext percent-format `.py` scripts, and make sure `*.ipynb` is git-ignored.
