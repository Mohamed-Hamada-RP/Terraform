export type Project = { title: string; status: string; text: string; tech: string[]; details: string[]; flow?: string[]; repo: string }
export const projects: Project[] = [
 { title: 'Netflix Clone CI/CD Pipeline with DevSecOps and Monitoring', status: 'Completed', repo: '',
  text: 'Designed and implemented an automated CI/CD pipeline using Jenkins to build, scan, and deploy a containerized Netflix Clone application.',
  tech: ['Jenkins','Docker','AWS EC2','SonarQube','OWASP Dependency-Check','Trivy','Prometheus','Grafana','Node Exporter','Bash'],
  flow: ['Developer','GitHub','Jenkins','SonarQube','OWASP Dependency-Check','Trivy','Docker Build','Docker Hub','AWS EC2','Prometheus + Grafana'],
  details: ['Built a 10-stage Jenkins Declarative Pipeline.','Integrated SonarQube analysis and Quality Gates.','Analysed dependencies with OWASP Dependency-Check.','Scanned the filesystem and Docker image with Trivy.','Built and pushed Docker images and deployed to AWS EC2.','Provisioned two Ubuntu EC2 servers for CI/CD and monitoring.','Automated Jenkins, Docker and Trivy installation with Bash.','Configured Prometheus, Node Exporter and Grafana.','Sent Gmail SMTP notifications with build logs and Trivy reports.'] },
 { title: 'AWS Infrastructure Automation with Terraform', status: 'Ongoing', repo: '',
  text: 'Working on automating AWS infrastructure using Terraform, focusing on infrastructure provisioning, secure storage, encryption, identity and access management, and cloud delivery.',
  tech: ['Terraform','AWS','Amazon S3','AWS KMS','CloudFront','IAM','VPC','Security Groups','Cloudflare DNS'],
  details: ['Focus areas: provisioning, secure storage, encryption, access management and cloud delivery.','Work in progress; not presented as production-ready.'] },
 { title: 'Kubernetes & Container Orchestration Labs', status: 'Learning lab', repo: '',
  text: 'Hands-on learning and implementation of Kubernetes concepts, container orchestration, application deployment, and cluster management.',
  tech: ['Docker','Kubernetes','YAML','Deployments','Services','ConfigMaps','Secrets','RBAC'], details: ['Lab exercises that will grow over time.'] },
]
