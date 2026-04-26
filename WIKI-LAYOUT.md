# Repository and GitHub wiki layout

* **This repository** ([OpenKotOR/wiki](https://github.com/OpenKotOR/wiki)) is the **source of truth** for maintained Markdown.  
* **Entry pages** (guides) live at the **repository root** (for example [Modding-KotOR-on-iOS.md](Modding-KotOR-on-iOS.md) and [KotOR-1-System-Layout.md](KotOR-1-System-Layout.md)) together with [Home.md](Home.md) and [`_Sidebar.md`](_Sidebar.md) for the GitHub wiki experience.  
* The **`wiki/`** directory (not to be confused with the repo’s own name) holds the long-running **file-format, Odyssey, and 2D table** documentation. Existing in-repo links point at paths under `wiki/`. A bulk move of that tree would require a **link-update migration**; until then, new guides at the root **link in** to `wiki/index.md` and related pages.

## Mirroring to the org website’s wiki

Maintainers can align [OpenKotOR/website.wiki](https://github.com/OpenKotOR/website.wiki) with the same `main` branch as this repo:

```sh
cd path/to/clone
git remote add website-wiki https://github.com/OpenKotOR/website.wiki.git
git push website-wiki main:main --force
```

Use the branch that exists on the wiki side (`main` or `master`) and adjust if the remote’s default is different. **Force** overwrites the wiki’s branch to match; coordinate with the team first.

## Submodule in the website project

[OpenKotOR/website](https://github.com/OpenKotOR/website) and related checkouts (for example the `openkotor-site` workspace) may add this repository as a **`wiki/`** [git submodule](https://git-scm.com/book/en/v2/Git-Tools-Submodules). After cloning, run: `git submodule update --init --recursive`.
