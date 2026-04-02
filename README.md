# Decentralized Compute Market (Render-style)

A professional-grade infrastructure for the "DePIN" (Decentralized Physical Infrastructure Networks) sector. This repository enables a permissionless market where users with excess GPU/CPU power can sell compute cycles to "Requesters" needing high-performance processing for AI models, 3D rendering, or scientific simulations.

## Core Features
* **Staking & Slashing:** Providers must stake tokens to ensure service quality; malicious actors or downtime results in slashed stakes.
* **Job Matching:** Automated pairing of compute jobs with available providers based on hardware specs and price.
* **Verification Proofs:** Logic for submitting "Proofs of Computation" to release held funds.
* **Flat Architecture:** Single-directory layout for the Marketplace, Escrow, and Provider Registry.

## Logic Flow
1. **Post:** Requester submits a Job (Task Hash + Budget).
2. **Bid:** Providers with matching hardware bid on the task.
3. **Execute:** The selected Provider performs the work off-chain.
4. **Submit:** Provider submits a result hash. Once verified, the Escrow releases payment.

## Setup
1. `npm install`
2. Deploy `ComputeMarket.sol`.
