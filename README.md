<div align="center">

# ☁️ The Cloud Optimist

**My blog about Cloud and DevOps: real stories, practical guides, and a bit of fun.**

[![Build and Deploy](https://github.com/antoinedelia/cloud-optimist/actions/workflows/main.yml/badge.svg?branch=master)](https://github.com/antoinedelia/cloud-optimist/actions/workflows/main.yml)
![Hugo](https://img.shields.io/badge/Hugo-34495e?logo=hugo&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-34495e?logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-S3_+_CloudFront-34495e)

<a href="https://cloud.antoinedelia.fr/en/"><img src=".github/images/hero.webp" alt="Home page of The Cloud Optimist, in English on desktop and in French on a phone in dark mode" width="100%"></a>

### [Read the blog →](https://cloud.antoinedelia.fr/en/)

[🇬🇧 English](https://cloud.antoinedelia.fr/en/) · [🇫🇷 Français](https://cloud.antoinedelia.fr/fr/) · [📡 RSS](https://cloud.antoinedelia.fr/en/index.xml)

</div>

## 📖 Where to start

| A production incident | An investigation | A strategy |
| :---: | :---: | :---: |
| <a href="https://cloud.antoinedelia.fr/en/posts/2026/the-day-i-accidentally-deleted-an-api-and-what-it-taught-me-about-devops/"><img src=".github/images/deleted-api.webp" alt="The Day I Accidentally Deleted An API and What It Taught Me About DevOps"></a> | <a href="https://cloud.antoinedelia.fr/en/posts/2025/on-the-trail-of-the-lost-resource-my-investigation-with-athena-and-cloudtrail/"><img src=".github/images/lost-resource.webp" alt="On The Trail of The Lost Resource"></a> | <a href="https://cloud.antoinedelia.fr/en/posts/2025/how-we-built-a-cicd-strategy-that-onboards-100-python-projects-in-under-a-minute/"><img src=".github/images/ci-cd.webp" alt="How We Built a CI/CD Strategy That Onboards 100+ Python Projects in Under a Minute"></a> |

- 💥 **[The day I accidentally deleted an API](https://cloud.antoinedelia.fr/en/posts/2026/the-day-i-accidentally-deleted-an-api-and-what-it-taught-me-about-devops/)**: a hot coffee, smooth music, and then a disaster. With the full post-mortem.
- 🕵️ **[On the trail of the lost resource](https://cloud.antoinedelia.fr/en/posts/2025/on-the-trail-of-the-lost-resource-my-investigation-with-athena-and-cloudtrail/)**: who created this Cognito User Pool four months ago? Athena and CloudTrail know, and the culprit is a surprise.
- 🏭 **[A CI/CD strategy for 100+ Python projects](https://cloud.antoinedelia.fr/en/posts/2025/how-we-built-a-cicd-strategy-that-onboards-100-python-projects-in-under-a-minute/)**: from no shared rules to onboarding everyone in under a minute.
- 🐍 **[uv: the best thing to happen to Python](https://cloud.antoinedelia.fr/en/posts/2025/uv-the-best-thing-that-happened-to-python-and-why-you-should-use-it/)**: how it made me like Python packaging at last.
- 🏷️ **[Why tagging your AWS resources is a must](https://cloud.antoinedelia.fr/en/posts/2025/why-tagging-your-aws-resources-is-a-must/)**: for your costs, your organization and your security.

Every article is written in both English and French. Comments are open below each one, and are stored in this repository's [discussions](https://github.com/antoinedelia/cloud-optimist/discussions).

## 🚀 Run it locally

You need:

- [Hugo](https://gohugo.io/installation/), in the version set in [`main.yml`](.github/workflows/main.yml)
- [Go](https://go.dev/doc/install), to download the theme
- [Dart Sass](https://sass-lang.com/install/), to build its styles

```sh
git clone https://github.com/antoinedelia/cloud-optimist.git
cd cloud-optimist/cloud
hugo serve --buildDrafts
```

Then open <http://localhost:1313>.

## ✍️ Write an article

From the `cloud` folder, create it in both languages, with the same folder name so that they link to each other:

```sh
hugo new content content/en/posts/2026/my-article/index.md
hugo new content content/fr/posts/2026/my-article/index.md
```

Put the cover image next to each `index.md`, and complete the front matter:

```yaml
tags:
    - AWS
categories: [ Cloud ]
image: cover.jpeg
```

Then open a pull request: its [checklist](.github/PULL_REQUEST_TEMPLATE.md) covers the rest. Drafts are visible in the preview, but not on the live site.

## 🏗️ From commit to cloud

```mermaid
flowchart LR
    PR[Pull request] --> Preview[Preview on GitHub Pages]
    PR --> Plan[Terraform plan]
    PR -->|merge| Master[master]
    Master --> Apply[Terraform apply]
    Apply --> S3[(S3 bucket)]
    S3 --> CF[CloudFront]
    CF --> Site([cloud.antoinedelia.fr])
```

- **Opening a pull request** publishes a preview, linked in a comment, and shows the Terraform plan if the infrastructure changed. The preview is removed when the pull request is closed.
- **Merging into `master`** deploys only what changed: the articles, the infrastructure, or both.

The story behind this setup is in [How I automated my blog to the Cloud](https://cloud.antoinedelia.fr/en/posts/2025/how-i-automated-my-blog-to-the-cloud/).

## 🗂️ Project structure

```text
cloud/                The Hugo site
├── config/_default/  Site settings
├── content/en/       Articles and pages in English
├── content/fr/       The same, in French
├── assets/           Avatar and icons
├── static/img/       Images used inside the articles
└── go.mod            Version of the theme
terraform/            AWS infrastructure
.github/workflows/    Previews and deployment
```

Theme: [Stack](https://github.com/CaiJimmy/hugo-theme-stack) by Jimmy Cai. The articles are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/).
