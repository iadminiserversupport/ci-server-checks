---
title: CI Server Checks
name: ci-server-checks
description: Runs server health, uptime, load, memory, and disk usage checks in a Drone pipeline.
author: iadminiserversupport
---

# CI Server Checks

A Drone plugin container image that reports target host information, uptime, load average, memory usage, and disk space during CI/CD pipeline runs.

## Parameters

* `PLUGIN_TARGET_HOST` (string, optional): Target hostname or environment label (defaults to container hostname).
* `PLUGIN_DISK_WARN_THRESHOLD` (number, optional): Disk usage percentage warning reference (default: `85`).

## Pipeline Example

```yaml
kind: pipeline
type: docker
name: default

steps:
  - name: server-checks
    image: ghcr.io/iadminiserversupport/ci-server-checks:latest
    settings:
      target_host: app-node-01
      disk_warn_threshold: 80
Cloud Server Management
For managed Linux and cloud server administration guidance, see Cloud Server Management.
