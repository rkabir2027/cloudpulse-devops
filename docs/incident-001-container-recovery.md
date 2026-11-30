# Incident 001 — Container Failure and Automatic Recovery

## Incident Summary

A controlled application termination was performed to validate CloudPulse's Docker restart policy and automatic recovery capabilities.

## Environment

- Docker Compose
- Python Flask
- Gunicorn
- Multi-stage Docker image
- Non-root container user

## Failure Simulation

The Gunicorn master process was terminated using SIGTERM.

## Observed Results

- Automatic container restart: Successful
- Restart count: 1
- Gunicorn restart time: Approximately 4 seconds
- First recorded successful health check: 8 seconds after termination
- HTTP health response: 200 OK

## Additional Finding

Gunicorn reported a permission error involving the non-root user's home directory.

## Remediation

Configure a dedicated home directory for the application user while retaining non-root execution.

Remediation verification: Pending.

## Lessons Learned

- Container restart policies enable basic automatic recovery.
- Health checks and restart policies serve different purposes.
- Application logs are essential for incident investigation.
- Minimal container images require careful user and permission configuration.
- Recovery time should be measured and documented.

## Conclusion

Automatic container recovery was successfully demonstrated in a controlled local environment.

## Remediation Verification

- Created a dedicated home directory for the non-root application user.
- Verified successful Gunicorn control socket creation.
- Confirmed continued non-root execution.
- Investigated a subsequent Gunicorn worker timeout.
- Verified automatic worker replacement.
- No container-level out-of-memory termination was recorded.
- Completed 20 consecutive health endpoint requests successfully.
- No new matching errors were observed during the final two-minute log inspection.

## Incident Status

Resolved for the local test environment. The original permission issue was corrected, and application availability was verified. The exact trigger of the worker timeout remains unconfirmed.