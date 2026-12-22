import { GitBranch, Container, ShieldCheck, Cloud, Activity, Terminal } from 'lucide-react'
export const skills = [
 { title: 'CI/CD & Version Control', icon: GitBranch, items: ['Jenkins','GitHub Actions','Argo CD','Git','GitHub'] },
 { title: 'Containers & Orchestration', icon: Container, items: ['Docker','Docker Hub','Kubernetes','OpenShift'] },
 { title: 'DevSecOps & Code Quality', icon: ShieldCheck, items: ['SonarQube','OWASP Dependency-Check','Trivy','GitLeaks'] },
 { title: 'Cloud & IaC', icon: Cloud, items: ['AWS','Terraform','Ansible'] },
 { title: 'Monitoring & Observability', icon: Activity, items: ['Prometheus','Grafana','Node Exporter'] },
 { title: 'Linux & Scripting', icon: Terminal, items: ['Red Hat','Ubuntu','Linux Administration','systemd','NGINX','Bash','Python'] },
]
