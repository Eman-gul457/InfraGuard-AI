# InfraGuard AI Demo Repository

This repository is a clean portfolio demo target for **InfraGuard AI**, an n8n-powered workflow that reviews infrastructure changes in GitHub Pull Requests using an LLM.

The repo contains realistic Terraform, Kubernetes, Docker, and GitHub Actions files. It is intentionally safe for screenshots, walkthroughs, and LinkedIn portfolio posts: no real credentials, no production deployment steps, and no cloud secrets.

## What InfraGuard AI Does

InfraGuard AI watches infrastructure Pull Requests, fetches the diff, sends the changed configuration to an AI model, and posts a structured review back to GitHub. The goal is to catch risky infrastructure changes before they reach production.

## Architecture Flow

GitHub PR → n8n Webhook → Fetch PR diff → AI Review → GitHub PR Comment

## Tech Stack

- n8n
- GitHub Webhooks
- Terraform
- Kubernetes
- Docker
- GitHub Actions
- Gemini/OpenAI

## Repository Structure

```text
infraguard-ai-demo/
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
├── docker/
│   └── Dockerfile
├── .github/
│   └── workflows/
│       └── deploy.yml
└── README.md
```

## Folder Explanation

- `terraform/` defines demo AWS-style infrastructure, including a private encrypted S3 bucket and an HTTPS-only security group.
- `k8s/` contains Kubernetes manifests for a small demo app with safe runtime settings, health probes, resource limits, service routing, and TLS ingress.
- `docker/` contains a simple non-root container image for the demo HTTP app.
- `.github/workflows/` contains CI checks for infrastructure files. It validates formatting and builds the demo container, but does not deploy to any real environment.

## Example AI Review Output

```text
InfraGuard AI Review

Summary:
The proposed infrastructure changes are mostly safe. The S3 bucket blocks public access and enables server-side encryption. The Kubernetes deployment uses non-root execution and resource limits.

Findings:
- Security: No exposed secrets or hardcoded cloud credentials detected.
- Reliability: Kubernetes readiness and liveness probes are configured.
- Scalability: Deployment uses 2 replicas and has CPU/memory limits.
- Cost: No high-cost managed services or oversized instance types detected.
- Deployment impact: CI validates manifests and Docker builds, but no real deployment is triggered.

Recommendation:
Approve for demo use. For production, add environment-specific state management, policy scanning, and stricter image provenance checks.
```

## Risk Types InfraGuard AI Can Detect

- Security risks such as public buckets, open security groups, privileged containers, missing TLS, and hardcoded secrets.
- Reliability risks such as missing probes, missing resource limits, single-replica workloads, and unsafe rollout settings.
- Scalability risks such as fixed capacity, missing autoscaling signals, and bottlenecked services.
- Cost risks such as oversized resources, expensive managed services, and unnecessary public networking.
- Deployment impact risks such as workflow changes, service exposure changes, and infrastructure drift.

## Demo Workflow Steps

1. Create a feature branch in this repository.
2. Modify one or more files under `terraform/`, `k8s/`, `docker/`, or `.github/workflows/`.
3. Open a Pull Request in GitHub.
4. GitHub sends the PR event to an n8n webhook.
5. n8n fetches the PR diff from GitHub.
6. n8n sends the diff to Gemini or OpenAI with an infrastructure review prompt.
7. The AI response is posted back as a GitHub PR comment.

## Demo Risky PR

The `risky-infra-change` branch is intentionally designed to introduce bad infrastructure patterns for testing. It removes or weakens protections across Kubernetes, Docker, Terraform, and GitHub Actions so InfraGuard AI can review a Pull Request and comment on the risks it detects.

This branch is for demo and validation only. It does not include real secrets, and the workflow changes only echo fake deploy commands instead of deploying to any cloud or cluster.

## Future Improvements

- Add Open Policy Agent or Checkov examples for comparison with AI review output.
- Add intentionally risky PR branches for demo scenarios.
- Add GitHub App authentication for a more production-like workflow.
- Add severity labels and structured JSON output from the AI reviewer.
- Add Slack or email notifications for high-risk infrastructure changes.

## Portfolio and LinkedIn Explanation

This project demonstrates how AI can be integrated into a DevOps review workflow without deploying anything to a real cloud account. It provides a realistic repository for showing how n8n can orchestrate GitHub events, PR diff retrieval, LLM analysis, and automated PR comments.

InfraGuard AI is designed as a practical portfolio project for AI automation, DevOps, cloud security, and infrastructure-as-code review.
