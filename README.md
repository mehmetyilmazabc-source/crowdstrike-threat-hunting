# CrowdStrike Falcon Threat Hunting & Detection Engineering

A collection of practical threat-hunting queries and detection engineering methodologies using CrowdStrike Falcon Advanced Event Search and CrowdStrike Query Language (CQL).

## Objectives

- Behavior-based threat hunting
- Adversarial persistence detection
- False-positive reduction
- Enterprise security monitoring
- Behavioral normalization
- Endpoint prevalence analysis
- MITRE ATT&CK mapping

## Detection Catalog

| Detection | MITRE ATT&CK | Query |
|---|---|---|
| Windows Scheduled Task Hunting | T1053.005 | [View CQL](detections/persistence/T1053.005/scheduled_task_hunting.cql) |

## Technical Publications

### Detecting Malicious Windows Scheduled Tasks with CrowdStrike Falcon

A practical methodology combining scheduled task telemetry, context-aware exclusions, behavioral normalization, and prevalence-based threat hunting.

[Read the full article on Medium](https://medium.com/@mehmetyilmazabc/detecting-malicious-windows-scheduled-tasks-with-crowdstrike-falcon-fc740d36bd8f)

## Technologies

- CrowdStrike Falcon
- CrowdStrike Query Language (CQL)
- Falcon LogScale
- Windows Security
- MITRE ATT&CK
- Threat Hunting
- Detection Engineering
- DFIR

## Usage

1. Open CrowdStrike Falcon Advanced Event Search.
2. Select an appropriate search time range.
3. Copy the relevant CQL query.
4. Review and customize exclusions.
5. Execute the query.
6. Investigate suspicious results.

## Limitations

These queries are designed for defensive threat hunting. Environmental exclusions may introduce detection blind spots. All queries should be independently validated before production deployment.

## Author

**Mehmet Yilmaz, CISSP**

Cybersecurity | Detection Engineering | Threat Hunting | DFIR

[Medium Profile](https://medium.com/@mehmetyilmazabc)

## License

This project is licensed under the MIT License.
