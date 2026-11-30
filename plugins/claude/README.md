# HeyDeer for Claude

Claude reviews its changes with [HeyDeer](https://heydeer.ai) before it pushes,
so problems get fixed before the pull request.

Ask for a review as usual, such as "review my changes before I push". Claude:

- runs `heydeer review` on your changes
- fixes what it agrees with and asks you about the rest
- reviews again until nothing is left, and opens the pull request when you ask
- on the pull request, fixes or declines HeyDeer's findings, and asks you
  before posting anything under your name

## Requirements

A GitHub repository with HeyDeer installed, and the
[HeyDeer CLI](https://heydeer.ai/docs/cli) signed in with `heydeer login`.
Claude installs the CLI with your permission if it's missing.

## Data

`heydeer review` sends the changes on your branch, and Claude's description of
them, to HeyDeer. HeyDeer keeps each review in your workspace's history, which
may include code excerpts. See [Security](https://heydeer.ai/security#retention)
and the [privacy policy](https://heydeer.ai/privacy).

On the pull request, Claude reads HeyDeer's comments through the `gh` CLI.

## License

MIT. The license doesn't cover the HeyDeer name and logo, including the icon
in `assets/`. See the [brand guidelines](https://heydeer.ai/brand) for how to
refer to HeyDeer.
