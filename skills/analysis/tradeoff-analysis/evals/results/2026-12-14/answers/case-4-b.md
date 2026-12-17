# GitHub Actions vs Jenkins for CI

## Questions I'd normally ask first

The right answer depends on these more than on either tool's features:

1. **Where does your code live?** GitHub.com, GitHub Enterprise Server, GitLab, Bitbucket, or several of these?
2. **Is there an existing Jenkins setup?** Is this a greenfield choice or a migration, and how many pipelines are involved?
3. **Hosting constraints.** Do builds need to run on-premises, air-gapped, or inside a private network?
4. **Team capacity.** Does someone own CI infrastructure, or do you want it to be someone else's problem?
5. **Build profile.** Roughly how many build minutes a month, which OSes (Linux, Windows, macOS), and any special hardware (GPUs, large-memory machines, licensed tools)?
6. **Compliance.** Do you have audit, data-residency or supply-chain requirements?

## Assumptions (in case you can't answer yet)

- Your code is on **GitHub.com**, or you're willing to move it there.
- This is a **new or small CI setup**, so there is no large Jenkins estate to migrate.
- Nobody on the team is dedicated to running CI.
- You have no strict air-gap or on-premises-only requirement.

If any of these is wrong, see "When Jenkins wins" below.

## How they compare

| Criterion | GitHub Actions | Jenkins |
|---|---|---|
| **Setup effort** | Close to none: add a YAML file under `.github/workflows/` | You install and configure a controller and agents, plus plugins |
| **Ongoing operations** | GitHub runs it (hosted runners); you own self-hosted runners if you use them | You own everything: upgrades, plugin compatibility, backups, scaling, security patches |
| **SCM integration** | Built in: PR checks, status, environments, secrets, OIDC to cloud providers | Possible through plugins; works with any SCM |
| **Pipeline language** | Declarative YAML, reusable workflows, composite actions | Jenkinsfile (Declarative or Scripted Groovy): more powerful but easier to over-engineer |
| **Ecosystem** | Marketplace actions, which you should pin to a commit SHA | Very large plugin ecosystem of mixed quality and maintenance |
| **Cost model** | Per-minute billing on hosted runners beyond your plan's included allowance; macOS and larger runners cost noticeably more | Software is free; you pay for infrastructure and engineering time |
| **Portability** | Tied to GitHub | SCM- and cloud-agnostic |
| **Flexibility / control** | Good, with limits (job time caps, runner sizes, fewer orchestration options) | Close to unlimited, including complex fan-out, long-running jobs and unusual hardware |
| **Security surface** | Smaller for you; main risks are third-party actions, `pull_request_target` misuse and token permissions | Larger: an internet-facing controller and frequent plugin security advisories |

## The real trade-off

The choice is mostly between **operational burden and control**, not features.

- **GitHub Actions** hands most of the operations work to GitHub. In return you depend on GitHub and accept some ceilings on configuration.
- **Jenkins** gives you full control and portability. In return you run a piece of infrastructure indefinitely. The hidden cost is people's time: plugin upgrades breaking builds, controller performance and keeping up with security patches. Teams tend to underestimate this.

## Recommendation

**Under the assumptions above, choose GitHub Actions.** For a team on GitHub without dedicated CI staff, removing a server you would otherwise maintain usually outweighs everything else. Tight PR integration and OIDC-based cloud deployment (no long-lived cloud secrets) are significant extra benefits.

### When Jenkins wins

Choose or keep Jenkins if one or more of these applies:

- **Your code isn't on GitHub**, or it is spread across several SCMs.
- **You have a large, working Jenkins estate.** Migration costs real money and carries risk. Move only if Jenkins is causing pain, not just because it's old.
- **You have strict on-premises or air-gapped requirements**, and GitHub Enterprise Server is not an option.
- **You need complex orchestration**: very long-running jobs, unusual hardware, or pipelines that are closer to workflow engines than CI.
- **You already have a platform team** that runs Jenkins well and treats it as a product.

### Middle ground

- **GitHub Actions with self-hosted runners.** This gives you GitHub's control plane with your own compute, for private-network access, special hardware or cost control. It is a common way to cover most "we need on-premises" needs without running Jenkins. Check GitHub's current pricing for self-hosted runner usage, because GitHub has changed its billing terms in this area.
- **Gradual migration.** Run new repos on Actions and leave stable Jenkins pipelines where they are until they need significant changes.

## How to check this before committing

1. **Pilot:** Port one representative pipeline, ideally your slowest or most awkward one. Compare build time, reliability and how hard the config is to maintain.
2. **Cost estimate:** Take last month's build minutes and price them by runner OS and size, using the current GitHub pricing page. Compare the result with Jenkins infrastructure costs plus a realistic number of engineer-hours per month spent maintaining it.
3. **Security baseline:** If you choose Actions, set default `GITHUB_TOKEN` permissions to read-only, pin third-party actions to SHAs, and restrict which actions are allowed at the org level.
4. **Exit cost:** Keep build logic in scripts (`make`, shell, Gradle tasks) and keep the CI YAML thin. Switching CI later then costs much less, whichever tool you pick.

## Bottom line

If you're on GitHub and don't want to run CI infrastructure, use **GitHub Actions**. If you're off GitHub, have strict on-premises constraints, or already run a healthy Jenkins setup, stay with **Jenkins**. Answer the six questions above and the choice is usually clear. If two or more of them point towards Jenkins, look again before deciding.
