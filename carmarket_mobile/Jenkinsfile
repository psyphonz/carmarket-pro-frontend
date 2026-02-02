// Declarative Jenkins Pipeline for CarMarket Mobile
// Stages: Checkout → Test → Build → Push → Deploy

pipeline {
    agent {
        // Use Docker agent with Flutter SDK for build stages
        docker {
            image 'cirrusci/flutter:stable'
            args '-v /var/run/docker.sock:/var/run/docker.sock'
        }
    }
    
    environment {
        // Docker registry (local)
        REGISTRY = 'localhost:5000'
        IMAGE_NAME = 'carmarket-mobile'
        
        // Minikube namespace
        K8S_NAMESPACE = 'staging'
        
        // Helm release name
        HELM_RELEASE = 'carmarket'
    }
    
    options {
        // Keep only last 10 builds
        buildDiscarder(logRotator(numToKeepStr: '10'))
        
        // Timeout entire pipeline after 20 minutes
        timeout(time: 20, unit: 'MINUTES')
        
        // Timestamps in console output
        timestamps()
    }
    
    stages {
        stage('Checkout') {
            steps {
                echo '📥 Checking out code from Gitea...'
                checkout scm
                
                script {
                    // Get commit info for tagging
                    env.GIT_COMMIT_SHORT = sh(
                        script: "git rev-parse --short HEAD",
                        returnStdout: true
                    ).trim()
                    
                    // Generate image tag: build_number-commit_hash
                    env.IMAGE_TAG = "${BUILD_NUMBER}-${GIT_COMMIT_SHORT}"
                }
                
                echo "Image will be tagged as: ${IMAGE_TAG}"
            }
        }
        
        stage('Install Dependencies') {
            steps {
                echo '📦 Installing Flutter dependencies...'
                sh '''
                    flutter --version
                    flutter pub get
                '''
            }
        }
        
        stage('Code Quality') {
            parallel {
                stage('Analyze') {
                    steps {
                        echo '🔍 Running Flutter analyzer...'
                        sh 'flutter analyze'
                    }
                }
                
                stage('Format Check') {
                    steps {
                        echo '📐 Checking code formatting...'
                        sh 'flutter format --set-exit-if-changed --dry-run .'
                    }
                }
            }
        }
        
        stage('Test') {
            steps {
                echo '🧪 Running unit tests...'
                sh '''
                    flutter test --coverage
                '''
                
                // Publish test results (requires JUnit plugin)
                // junit 'test-results/*.xml'
                
                // Publish coverage (requires Coverage plugin)
                // publishHTML(target: [
                //     reportDir: 'coverage',
                //     reportFiles: 'index.html',
                //     reportName: 'Coverage Report'
                // ])
            }
        }
        
        stage('Build Docker Image') {
            steps {
                script {
                    echo "🐳 Building Docker image: ${IMAGE_NAME}:${IMAGE_TAG}"
                    
                    // Build image (requires Docker installed on Jenkins)
                    sh """
                        docker build -t ${IMAGE_NAME}:${IMAGE_TAG} .
                        docker tag ${IMAGE_NAME}:${IMAGE_TAG} ${IMAGE_NAME}:latest
                    """
                }
            }
        }
        
        stage('Push to Registry') {
            steps {
                script {
                    echo "📤 Pushing to local registry: ${REGISTRY}"
                    
                    sh """
                        docker tag ${IMAGE_NAME}:${IMAGE_TAG} ${REGISTRY}/${IMAGE_NAME}:${IMAGE_TAG}
                        docker tag ${IMAGE_NAME}:${IMAGE_TAG} ${REGISTRY}/${IMAGE_NAME}:latest
                        
                        docker push ${REGISTRY}/${IMAGE_NAME}:${IMAGE_TAG}
                        docker push ${REGISTRY}/${IMAGE_NAME}:latest
                    """
                }
            }
        }
        
        stage('Deploy to Minikube') {
            steps {
                script {
                    echo "🚀 Deploying to Kubernetes (${K8S_NAMESPACE})..."
                    
                    // Install/upgrade using Helm
                    sh """
                        helm upgrade --install ${HELM_RELEASE} ./helm/carmarket \
                            --namespace ${K8S_NAMESPACE} \
                            --create-namespace \
                            --set image.repository=${REGISTRY}/${IMAGE_NAME} \
                            --set image.tag=${IMAGE_TAG} \
                            --set ingress.enabled=true \
                            --wait \
                            --timeout 5m
                    """
                    
                    // Get deployment status
                    sh """
                        kubectl get pods -n ${K8S_NAMESPACE} -l app.kubernetes.io/name=carmarket
                        kubectl get svc -n ${K8S_NAMESPACE} -l app.kubernetes.io/name=carmarket
                    """
                }
            }
        }
        
        stage('Smoke Test') {
            steps {
                script {
                    echo '🔥 Running smoke tests...'
                    
                    // Get service URL
                    def serviceUrl = sh(
                        script: """
                            minikube service ${HELM_RELEASE}-carmarket \
                                --namespace ${K8S_NAMESPACE} \
                                --url
                        """,
                        returnStdout: true
                    ).trim()
                    
                    echo "Service URL: ${serviceUrl}"
                    
                    // Simple health check
                    sh """
                        sleep 10  # Wait for pods to be ready
                        curl --fail --silent --show-error ${serviceUrl} || exit 1
                    """
                    
                    echo "✅ App is reachable at: ${serviceUrl}"
                }
            }
        }
    }
    
    post {
        success {
            echo '✅ Pipeline completed successfully!'
            
            // Optionally send notification
            // slackSend(color: 'good', message: "Build ${BUILD_NUMBER} succeeded")
        }
        
        failure {
            echo '❌ Pipeline failed!'
            
            // Collect logs for debugging
            sh '''
                kubectl logs -n ${K8S_NAMESPACE} -l app.kubernetes.io/name=carmarket --tail=50 || true
            '''
            
            // slackSend(color: 'danger', message: "Build ${BUILD_NUMBER} failed")
        }
        
        always {
            // Cleanup Docker images to save space
            sh '''
                docker image prune -f --filter "until=24h"
            '''
        }
    }
}
