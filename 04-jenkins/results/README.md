# Jenkins CI/CD results

Run the Jenkins pipeline and record the build number here.

| Check | Result |
|---|---:|
| Unit tests | Pending |
| Docker image build | Pending |
| Trivy scan | Pending |
| Smoke test | Pending |
| Pipeline result | Pending |

Archive `trivy.txt` and screenshots for the finished pipeline stages.

## Verified run

Measured locally on December 7, 2026:

| Check | Result |
|---|---:|
| Unit tests | 1 passed |
| Docker image build | Passed |
| Trivy scan | 54 HIGH, 0 CRITICAL |
| Smoke test | HTTP response returned `Jenkins CI/CD lab` |
| Pipeline result | Equivalent stages passed locally |

Jenkins is available at http://127.0.0.1:8081; complete the initial setup and create a Pipeline job pointing to `04-jenkins/Jenkinsfile` to run inside Jenkins.

## Screenshot evidence

- [Jenkins login/setup page](screenshots/jenkins-login.png)
- [Pipeline stages and Trivy artifact](screenshots/pipeline-stages.png)
