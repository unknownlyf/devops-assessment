# DevOps Internship Assessment

**Project by**: Shreyas Satpute  
**Repository**: [https://github.com/unknownlyf/devops-assessment](https://github.com/unknownlyf/devops-assessment)  
**GHCR Image**: `ghcr.io/unknownlyf/devops-assessment:main`

---

## 🎯 Objective

This project demonstrates the complete containerization and deployment pipeline for a Next.js application using:
- **Docker** for containerization  
- **GitHub Actions** for CI/CD automation  
- **GitHub Container Registry (GHCR)** for image storage  
- **Kubernetes (Minikube)** for orchestration  

---

## 📋 Assessment Requirements

### ✅ Completed Requirements

1. **Next.js Application**: Created a professional Next.js application with custom content  
2. **Docker Containerization**: Multi-stage Dockerfile following best practices  
3. **GitHub Actions Workflow**: Automated build and push to GHCR on main branch commits  
4. **Kubernetes Manifests**: Complete deployment and service configurations with health checks  
5. **Documentation**: Comprehensive setup and deployment instructions  

---

## 🏗️ Project Structure

```
devops-assessment/
├── .github/
│   └── workflows/
│       └── docker-build.yml       # GitHub Actions CI/CD pipeline
├── k8s/
│   ├── deployment.yaml             # Kubernetes deployment manifest
│   └── service.yaml                # Kubernetes service manifest
├── pages/
│   └── index.js                    # Custom Next.js home page
├── styles/
│   └── Home.module.css             # Styling
├── Dockerfile                      # Multi-stage Docker configuration
├── package.json                    # Node.js dependencies
└── README.md                       # This documentation
```

---

## 🛠️ Technology Stack

- **Frontend**: Next.js 14, React 18  
- **Containerization**: Docker with multi-stage builds  
- **CI/CD**: GitHub Actions  
- **Registry**: GitHub Container Registry (GHCR)  
- **Orchestration**: Kubernetes (Minikube)  
- **Environment**: Node.js 20, Alpine Linux  

---

## 🚀 Local Development

### Prerequisites

- Node.js 20+  
- Docker Desktop  
- Git  

### Running Locally

1. **Clone the repository**:
   ```bash
   git clone https://github.com/unknownlyf/devops-assessment.git
   cd devops-assessment
   ```

2. **Install dependencies**:
   ```bash
   npm install
   ```

3. **Run development server**:
   ```bash
   npm run dev
   ```

4. **Access the application**:
   Open [http://localhost:3000](http://localhost:3000) in your browser

---

## 🐳 Docker Implementation

### Dockerfile Features

- **Multi-stage build** for optimized image size  
- **Non-root user** for security  
- **Alpine Linux** base for minimal footprint  
- **Production-ready** Next.js build  

### Building the Docker Image

```bash
# Build the image
docker build -t devops-assessment:local .

# Run the container
docker run -p 3000:3000 devops-assessment:local
```

---

## 🔄 CI/CD Pipeline

### GitHub Actions Workflow

The `.github/workflows/docker-build.yml` file automates:

1. **Trigger**: On push to main branch  
2. **Build**: Docker image creation  
3. **Push**: Image upload to GHCR  
4. **Tagging**: Proper version management  

### Workflow Features

- Automatic image building on code changes  
- Secure authentication with GitHub Container Registry  
- Proper image tagging and versioning  
- Build optimization and caching  

---

## ☸️ Kubernetes Deployment

### Prerequisites for Kubernetes Deployment

- Minikube installed and running  
- kubectl configured  

### Deployment Method 1: Using GHCR (External Registry)

⚠️ **Note**: This method encountered authentication issues during development.

```bash
# Start Minikube
minikube start

# Apply manifests
kubectl apply -f k8s/

# Check deployment
kubectl get pods
```

### Deployment Method 2: Local Docker Build (Recommended)

This is the **proven solution** that resolves registry authentication issues:

```bash
# 1. Connect to Minikube's Docker environment
minikube docker-env | Invoke-Expression  # PowerShell
# OR
eval $(minikube docker-env)  # Bash/Zsh

# 2. Build image directly in Minikube
docker build -t devops-assessment:local .

# 3. Apply updated manifests (uses imagePullPolicy: Never)
kubectl apply -f k8s/

# 4. Check pods status
kubectl get pods

# 5. Access the application
minikube service nextjs-app-service
```

### Kubernetes Manifests

#### deployment.yaml
- **Replicas**: 2 instances for high availability  
- **Health Checks**: Readiness and liveness probes  
- **Security**: Non-root container execution  
- **Resource Management**: CPU and memory limits  

#### service.yaml
- **Type**: NodePort for local access  
- **Port Mapping**: External access to port 3000  
- **Load Balancing**: Distributes traffic across pods  

---

## 🔧 Troubleshooting Guide

### Issue 1: ErrImagePull / ImagePullBackOff

**Problem**: Kubernetes cannot pull the image from GHCR  
```
pod "nextjs-app-deployment-xxx" 0/1 ErrImagePull 0 9s
```

**Root Cause**: Authentication issues with GitHub Container Registry in Minikube  

**Solutions Attempted**:
1. ❌ Changed GHCR visibility to public  
2. ❌ Used `minikube cache add` command  
3. ❌ Used `minikube image load` command  
4. ❌ Created Kubernetes secrets for GHCR authentication  

**✅ Final Solution**: Build image directly in Minikube's Docker environment
```bash
# Connect to Minikube Docker
minikube docker-env | Invoke-Expression

# Build locally
docker build -t devops-assessment:local .

# Update deployment.yaml to use local image with imagePullPolicy: Never
```

### Issue 2: Image Tag Mismatch

**Problem**: Deployment manifest using `:latest` but image tagged as `:main`

**Solution**: Updated deployment.yaml to use correct image tag:
```yaml
image: ghcr.io/unknownlyf/devops-assessment:main  # Correct tag
```

### Issue 3: Terminal Session Docker Environment

**Problem**: Docker commands not pointing to Minikube after new terminal session  

**Solution**: Re-run the docker-env command in each new terminal:
```bash
minikube docker-env | Invoke-Expression
```

---

## 📊 Deployment Verification

### Health Check Commands

```bash
# Check pod status
kubectl get pods

# View detailed pod information
kubectl describe pods

# Check service status
kubectl get services

# View application logs
kubectl logs -l app=nextjs-app

# Access application
minikube service nextjs-app-service
```

### Expected Results

- **Pods Status**: `Running` (2/2 ready)  
- **Service Status**: `NodePort` with external access  
- **Application**: Accessible via browser with professional landing page  

---

## 🎓 Key Learning Outcomes

1. **Container Best Practices**: Multi-stage Docker builds for production  
2. **CI/CD Automation**: GitHub Actions for seamless deployments  
3. **Kubernetes Fundamentals**: Pod management, services, and health checks  
4. **Problem Solving**: Registry authentication and local development workflows  
5. **DevOps Pipeline**: Complete end-to-end deployment automation  

---

## 🔗 Additional Resources

- **Live Application**: Access via `minikube service nextjs-app-service`  
- **Source Code**: [GitHub Repository](https://github.com/unknownlyf/devops-assessment)  
- **Container Image**: [GHCR Package](https://ghcr.io/unknownlyf/devops-assessment:main)  

---

## 📞 Contact

**Author**: Shreyas Satpute  
**Project**: DevOps Internship Assessment  
**Completion Date**: 2025  

*This project demonstrates proficiency in modern DevOps practices, container orchestration, and automated deployment pipelines.*
