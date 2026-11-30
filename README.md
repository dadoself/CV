# Curriculum Vitae

**Professional profiles, maintained as code.**

This repository contains my CVs in multiple languages and professional profiles, generated from structured YAML data using [RenderCV](https://github.com/rendercv/rendercv).

The project aims to maintain a shared, version-controlled source while producing tailored CVs for different professional roles and audiences.

[![Publish CV](https://github.com/dadoself/CV/actions/workflows/publish.yml/badge.svg?branch=main)](https://github.com/dadoself/CV/actions/workflows/publish.yml)
[![Latest Release](https://img.shields.io/github/v/release/dadoself/CV?label=latest%20release)](https://github.com/dadoself/CV/releases/latest)
[![CalVer - YYYY.0M.MODIFIER](https://img.shields.io/badge/calver-YYYY.0M.MODIFIER-22bfda.svg)](https://calver.org/)
[![Built with RenderCV](https://shields.io)](https://github.com/rendercv/rendercv)

## Download CV

The latest versions are always available through GitHub Releases.

| Professional Profile | English | Italiano |
|---|---|---|
| Software Engineer | [Download PDF](https://github.com/dadoself/CV/releases/latest/download/davide_bianco_cv_generic_en.pdf) | [Scarica PDF](https://github.com/dadoself/CV/releases/latest/download/davide_bianco_cv_generic_it.pdf) |
| Android Engineer | [Download PDF](https://github.com/dadoself/CV/releases/latest/download/davide_bianco_cv_android_en.pdf) | [Scarica PDF](https://github.com/dadoself/CV/releases/latest/download/davide_bianco_cv_android_it.pdf) |

[**Browse all releases and build artifacts →**](https://github.com/dadoself/CV/releases)

## Project Overview

Rather than maintaining four independent documents, this project uses a shared configuration and reusable content to generate multiple CV variations.

The generated profiles are:

- **Software Engineer** – focused on software engineering, systems and low-level development.
- **Android Engineer** – focused on senior Android engineering and native development.

Each profile is available in English and Italian.

### Technology Stack

| Technology | Purpose |
|---|---|
| [RenderCV](https://github.com/rendercv/rendercv) | CV generation and document rendering |
| [Emrichen](https://github.com/con2/emrichen) | YAML templating and configuration |
| [Just](https://github.com/casey/just) | Build orchestration |
| GitHub Actions | Continuous Integration and Release automation |

## How It Works

The generation process is based on three main components:

**1. Content**

Professional information is maintained in YAML files, with separate localized content for English and Italian.

**2. Configuration**

`RenderCV.in.yaml` defines the document configuration, including:

- Professional headline
- Language and localization
- Platform-specific accent colors
- Output naming conventions
- RenderCV design and layout

Emrichen processes the template and produces the configuration consumed by RenderCV.

**3. Build**

Just orchestrates the generation and validation of all CV variations.

The build process ensures that every expected profile and language produces a valid PDF.

## Repository Structure

```text
.
├── .github/
│   └── workflows/
│       └── publish.yml
├── sections/
│   ├── education.in.yaml
│   ├── experience.in.yaml
│   ├── honors.in.yaml
│   ├── skills.in.yaml
│   └── summary.in.yaml
├── RenderCV.in.yaml
├── sections.in.yaml
├── sections_en.in.yaml
├── sections_it.in.yaml
└── justfile
```

Generated files are kept separate from the source configuration:

- `emrichen_output/` – processed YAML configurations.
- `rendercv_output/` – RenderCV generated documents and intermediate files.
- `the_output/` – final PDF documents, organized by professional profile.

## Build Locally

### Requirements

- Python 3.10+
- [Just](https://github.com/casey/just)
- [Emrichen](https://github.com/con2/emrichen)
- [RenderCV](https://github.com/rendercv/rendercv)

Install the Python dependencies:

```bash
pip install emrichen
pip install "rendercv[full]"
```

Install Just following its [official installation instructions](https://github.com/casey/just#installation).

### Generate all CVs

Run:

```bash
just publish-all
```

This command:

1. Cleans previous generated output.
2. Processes the YAML templates with Emrichen.
3. Generates all CV variations with RenderCV.
4. Organizes the resulting PDFs.
5. Verifies that all expected documents have been generated.

To inspect the available recipes:

```bash
just --list
```

## Continuous Integration and Delivery

GitHub Actions automates the build and publication process.

The workflow is triggered by:

- Pushes to `main`.
- Pull requests targeting `main`.
- Version tags following the project's CalVer convention.

The pipeline consists of two jobs:

**Build**

- Installs the required dependencies.
- Generates all CV variations.
- Validates the generated documents.
- Uploads the generated files as workflow artifacts.

**Release**

When a version tag is pushed, the workflow:

- Retrieves the generated artifacts.
- Packages the intermediate outputs.
- Creates a GitHub Release.
- Attaches the generated PDFs and build artifacts.
- Automatically generates release notes.

### Versioning

Releases follow a Calendar Versioning convention:

```text
vYYYY.MM.MODIFIER
```

For example:

```text
v2026.11.astronaut
```

Each release represents a snapshot of the CVs generated from a specific Git revision.

[**View the latest release →**](https://github.com/dadoself/CV/releases/latest)

---

*Built and maintained with [RenderCV](https://github.com/rendercv/rendercv), [Emrichen](https://github.com/con2/emrichen) and [Just](https://github.com/casey/just).*
