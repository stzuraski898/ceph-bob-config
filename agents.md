# Project Memory File for Ceph

This file contains project-specific context, conventions, and learnings for the Ceph distributed storage system.

## Project Overview

Ceph is a unified, distributed storage system designed for excellent performance, reliability, and scalability. It provides object, block, and file storage in a single unified system.

## Repository Structure

- `src/` - Core Ceph source code
  - `mon/` - Monitor daemon
  - `osd/` - Object Storage Daemon
  - `mds/` - Metadata Server
  - `mgr/` - Manager daemon
  - `rgw/` - RADOS Gateway (object storage)
  - `common/` - Common utilities and libraries
  - `test/` - Test suites
- `qa/` - Quality assurance and testing infrastructure
- `doc/` - Documentation
- `cmake/` - CMake build configuration
- `debian/` - Debian packaging
- `systemd/` - Systemd service files
- `monitoring/` - Grafana dashboards and Prometheus configs

## Key Terminology

- **RADOS** - Reliable Autonomic Distributed Object Store (the foundation)
- **OSD** - Object Storage Daemon (stores data)
- **MON** - Monitor (maintains cluster state)
- **MDS** - Metadata Server (for CephFS)
- **MGR** - Manager (provides monitoring and management)
- **RGW** - RADOS Gateway (S3/Swift compatible object storage)
- **Pool** - Logical partition for storing objects
- **PG** - Placement Group (shards data across OSDs)
- **CRUSH** - Controlled Replication Under Scalable Hashing (data placement algorithm)

## Build System

- Uses CMake as the primary build system
- Run `./do_cmake.sh` to configure the build
- Dependencies can be installed via `./install-deps.sh`
- Build documentation with `admin/build-doc`

## Testing Conventions

- End-to-end tests are preferred over unit tests for validating behaviors
- Test infrastructure is in `qa/` directory
- Use `qa/run-standalone.sh` for running standalone tests
- Valgrind suppressions are in `qa/valgrind.supp`

## Code Conventions

- Follow the guidelines in `CodingStyle` and `CONTRIBUTING.rst`
- Use `SubmittingPatches.rst` for patch submission guidelines
- Backport process documented in `SubmittingPatches-backports.rst`
- Security issues follow `SECURITY.md`

## Common Development Tasks

### Running Tests
```bash
# Run specific test suite
cd build
ctest -R <test_pattern>

# Run with valgrind
ctest -R <test_pattern> --verbose
```

### Building Documentation
```bash
cd doc
./admin/build-doc
./admin/serve-doc  # Serve locally for preview
```

### Backporting Changes
- Follow the workflow in `BobOutput/Notes/BackportProperWorkflow.md`
- Use scripts in `BobOutput/Scripts/` for automation
- Reference `BobOutput/Notes/BackportStatus.md` for tracking

## Important Files to Check

- `CMakeLists.txt` - Build configuration
- `ceph.spec.in` - RPM packaging spec
- `debian/control` - Debian package dependencies
- `.gitmodules` - Git submodules (SPDK, RocksDB, etc.)

## Development Environment

- Supports Linux (primary), FreeBSD, Windows (limited)
- Container-based builds available via `container/build.sh`
- Use `ceph-menv/` for managing multiple build environments

## Collective Learnings

(This section will grow as we encounter and solve issues)

### Build Issues
- If build fails with missing dependencies, run `./install-deps.sh` first
- For container builds, use `container/build.sh` for consistent environment

### Testing Best Practices
- Always reproduce bugs in end-to-end scenarios before fixing
- Check `qa/valgrind.supp` for known valgrind suppressions
- Use relative paths in test scripts for portability

### Code Review
- Large changes should be broken into logical commits
- Each commit should build and pass tests independently
- Include test coverage for new features