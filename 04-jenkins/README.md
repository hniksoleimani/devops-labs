# Lab 04: Jenkins CI/CD pipeline

## Goal

Create and run a Jenkins pipeline that tests application code, builds a Docker image, scans it with Trivy and performs an HTTP smoke test.

## Start Jenkins

```bash
chmod +x 04-jenkins/scripts/*.sh
04-jenkins/scripts/setup.sh
```

Open http://127.0.0.1:8081.

## Create the pipeline

1. Get the initial administrator password:

```bash
docker exec 04-jenkins-jenkins-1 cat /var/jenkins_home/secrets/initialAdminPassword
```

2. Complete Jenkins setup.
3. Create a **Pipeline** job.
4. Set the **Pipeline script from SCM** repository to this repository.
5. Set the script path to `04-jenkins/Jenkinsfile`.
6. Run the job.

## Pipeline stages

1. Unit test
2. Docker image build
3. Trivy HIGH/CRITICAL scan
4. Container smoke test

The Trivy report is archived as `04-jenkins/results/trivy.txt` and as a Jenkins artifact.

## Evidence

### Jenkins setup

![Jenkins login page](results/screenshots/jenkins-login.png)

### Pipeline stages and artifact

![Jenkins pipeline stages and Trivy artifact](results/screenshots/pipeline-stages.png)

## Cleanup

```bash
04-jenkins/scripts/cleanup.sh
```
