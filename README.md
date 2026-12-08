# RitualDev Enterprise Defense Gate (`ritualdev-enterprise-defense`)

[![CI](https://github.com/RitualDev-Lab/ritualdev-enterprise-defense/actions/workflows/ci.yml/badge.svg)](https://github.com/RitualDev-Lab/ritualdev-enterprise-defense/actions)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
[![Secured by AgentShield](https://ritualdev.in/badges/secured-by-agentshield.svg)](https://ritualdev.in)

### Zero-Friction 30-Second CI Quickstart

```yaml
- uses: RitualDev-Lab/ritualdev-enterprise-defense@v1
```

<p align="center">
  <img src="assets/demo.gif" alt="RitualDev Enterprise Defense Gate Demo" width="820" />
</p>

> 7-second terminal demo (see [`assets/demo.tape`](assets/demo.tape)): Single-action PR security gate executing sandbox checks, WebSecAuditor AST scans, and SARIF upload.

### Hard Benchmarks: Before vs After

| CI Security Pipeline | Ad-Hoc Scripts (3–4 Jobs) | With `ritualdev-enterprise-defense` | Improvement |
| :--- | :---: | :---: | :---: |
| **Workflow boilerplate** | Multiple manual steps | **Single YAML `uses:` block** | **< 60s setup** |
| **Security findings format** | Unstructured stdout logs | **Standard SARIF + HTML executive audit** | **Native GitHub Code Scanning** |
| **Supply-chain readiness** | Partial lint checks | **Sandbox + AST + secret redaction gate** | **PR merge blocked on High/Critical** |


> Turnkey, single-action enterprise security gate for GitHub Actions. Runs AgentShield sandboxed execution, WebSecAuditor AST audits, SARIF GitHub Code Scanning upload, and executive HTML security report archiving.

---

## ⚡ Quickstart

Drop this job into your `.github/workflows/ci.yml`:

```yaml
name: "CI & Security Gate"

on:
  pull_request:
    branches: [main, master]
  push:
    branches: [main, master]

permissions:
  contents: read
  pull-requests: write
  security-events: write
  actions: read

jobs:
  defense-gate:
    name: "RitualDev Enterprise Defense"
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - uses: actions/setup-node@v4
        with:
          node-version: 22

      - name: "Run Enterprise Defense Gate"
        uses: RitualDev-Lab/ritualdev-enterprise-defense@v1
        with:
          test-command: "npm test"
          profile: "strict"
          network-policy: "allow-git-only"
          fail-on-severity: "HIGH"
          upload-sarif: "true"
          archive-report: "true"
```

---

## 🛡️ Core Capabilities

| Capability | Component | Description |
| :--- | :--- | :--- |
| **Sandboxed Execution** | `@ritualdev-lab/agentshield` | Confines test processes inside Bubblewrap/Seatbelt/LowBox containers with zero-leak egress. |
| **AST Security Audit** | `@ritualdev-lab/web-sec-auditor` | Inter-procedural static AST taint analysis detecting prompt injections, API keys, and unsafe sinks. |
| **GitHub Code Scanning** | `OASIS SARIF v2.1.0` | Native ingestion into GitHub Security tab with 1-click remediation diffs. |
| **Executive Reports** | HTML Audit Dossier | Downloadable single-file executive compliance report ready for SOC 2 and ISO 27001 auditors. |
| **Strict Air-Gapping** | `AGENTSHIELD_AIR_GAPPED=1` | Blocks all outbound telemetry; 100% offline analysis. |

---

## 📋 Inputs

| Input | Description | Default |
| :--- | :--- | :--- |
| `test-command` | Test command to execute inside sandboxed container | `npm test` |
| `profile` | AgentShield isolation profile (`strict`, `balanced`, `monitor`) | `strict` |
| `network-policy` | Egress network rule (`allow-git-only`, `loopback-only`, `air-gapped`) | `allow-git-only` |
| `sarif-file` | Target path for SARIF v2.1.0 report | `results.sarif` |
| `html-report` | Target path for HTML executive report | `report.html` |
| `fail-on-severity` | Severity threshold to fail build (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`, `NEVER`) | `HIGH` |
| `upload-sarif` | Whether to upload SARIF to GitHub Code Scanning | `true` |
| `archive-report` | Whether to upload HTML report as workflow artifact | `true` |
| `air-gapped` | Force 100% offline air-gapped zero outbound telemetry | `true` |

---

## 📄 License

Apache-2.0 © [RitualDev Lab](https://ritualdev.in).

---

---

## 💖 Sponsor & Support

If you find this project valuable, consider supporting our open-source development:

[![Sponsor on Dodo Payments](https://img.shields.io/badge/Sponsor_via_Dodo-Payments-8b5cf6?style=for-the-badge&logo=shield&logoColor=white)](https://checkout.dodopayments.com/buy/pdt_0NpjONGugY5QkrFDUaPva)
[![Interactive Donation Portal](https://img.shields.io/badge/Donation_Portal-Cards%20%7C%20UPI%20%7C%20Apple%20Pay-ff5964?style=for-the-badge&logo=heart&logoColor=white)](https://ritualdev.in/donate)
[![GitHub Sponsors](https://img.shields.io/badge/GitHub_Sponsors-RitualDev--Lab-ea4aaa?style=for-the-badge&logo=githubsponsors&logoColor=white)](https://github.com/sponsors/RitualDev-Lab)

- [**⚡ 1-Click Dodo Payments Checkout**](https://checkout.dodopayments.com/buy/pdt_0NpjONGugY5QkrFDUaPva)
- [**🎁 Interactive Donation Portal**](https://ritualdev.in/donate)
- [**❤️ GitHub Sponsors**](https://github.com/sponsors/RitualDev-Lab)

---

## 🛡️ Community & Governance
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Contributing Guidelines](CONTRIBUTING.md)
- [Security Policy](SECURITY.md)
- [Accessibility Statement](ACCESSIBILITY.md)
- [License](LICENSE)
