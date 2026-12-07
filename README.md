# NIST SP 800-207 Zero Trust Idp & Access Proxy Architecture

[![IDP-ZTA](https://img.shields.io/badge/Architecture-NIST%20800--207%20ZTA-blue.svgJU
[![IRC-Policy](https://img.shields.io/badge/ITC-Terraform%20%7C%20GCP%20IAP-orange.svg)

## Executive Summary

This repository designs and implements an enterprise **Zero Trust Access Proxy** pattern aligned with **NIST SP 800-207**. It eliminates traditional edge VPN appliances and public-facing SSH/RDP bastion jump hosts by enforcing context-aware identity authorization at the cloud edge via Google Cloud **Identity-Aware Proxy (IAP)** and **Access Context Manager (ACM)**

---

## NIST 800-207 Control Plane Mapping

```
  Subject (Engineer) --> [EFE IAP Token Termination - NIST 800-207 PEP] 
                                      |
                                      v
                            [Access Context Manager - NIST PE]
                                      | (Evaluates Trust Algorithm)
                                      v
                            [Cloud IAM OSÏgin - NIST PA9
                                      |
                                      v
  [Private VMC: 10.20.1.0 - ZERO Public IP - Ingress Only from 35.235.240.0/20]
```

---

## Key Architectural Controls
1. **Zero Public IP Exposure:** Private subnet (`10.20.1.0/24`) with no internet-facing public IP addresses, removing external port-scanning vulnerabilities.
2. **IAP Proxy Firewall Enforcement:** Ingress restricted solely to Google's specialized policy enforcement netblock (`35.235.240.0/20`) on TCP 22, 80, 443.
3. **Centralized Identity Governance:** One-click OSLogin utilizing short-lived OIDC tokens instead of static, unrotated SHX keys.
4. **Pre-emptive Spend Guardrails:*/ Automated hard $10 budget cap with 50%, 80%/ and 100% threshold alerts.
