
# Find Latest Ubuntu 24.04 LTS AMI

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

# IAM Assume Role Policy

data "aws_iam_policy_document" "ec2_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

# IAM Role

resource "aws_iam_role" "ec2_role" {
  name               = "${var.project_name}-ec2-role"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json

  tags = {
    Environment = var.environment
  }
}

# Instance Profile

resource "aws_iam_instance_profile" "ec2_profile" {
  name = "${var.project_name}-instance-profile"
  role = aws_iam_role.ec2_role.name
}

# EC2 Instance - Ubuntu

resource "aws_instance" "web" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]

  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  user_data = <<-EOF
#!/bin/bash

apt-get update -y
apt-get install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /var/www/html/index.html <<'HTML'

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>InfraFlow | DevOps Portfolio</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
    scroll-snap-type: y proximity;
}

body {
    font-family: "Segoe UI", Arial, sans-serif;
    color: #172b4d;
    background: #fff;
}

:root {
    --blue: #2563eb;
    --orange: #ff9900;
    --dark: #172b4d;
    --muted: #64748b;
    --light: #f8fafc;
    --border: #e2e8f0;
}

/* NAVBAR */

header {
    height: 75px;
    position: fixed;
    top: 0;
    width: 100%;
    z-index: 100;
    background: rgba(255,255,255,.96);
    border-bottom: 1px solid var(--border);
    backdrop-filter: blur(10px);
}

.navbar {
    width: 85%;
    height: 100%;
    margin: auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 25px;
    font-weight: 800;
    color: var(--dark);
}

.logo span {
    color: var(--blue);
}

.logo b {
    color: var(--orange);
}

nav {
    display: flex;
    gap: 30px;
}

nav a {
    text-decoration: none;
    color: #475569;
    font-size: 14px;
    font-weight: 600;
}

nav a:hover {
    color: var(--blue);
}

.menu {
    display: none;
    border: 0;
    background: none;
    font-size: 25px;
    cursor: pointer;
}

/* FOUR SLIDES */

.slide {
    min-height: 100vh;
    padding: 110px 8% 55px;
    display: flex;
    align-items: center;
    scroll-snap-align: start;
}

.container {
    width: 100%;
    max-width: 1150px;
    margin: auto;
}

/* SLIDE 1 */

#home {
    background:
        radial-gradient(circle at 85% 35%, #fff0d5, transparent 30%),
        linear-gradient(120deg, #ffffff, #f4f8ff);
}

.hero {
    display: grid;
    grid-template-columns: 1.2fr .8fr;
    align-items: center;
    gap: 60px;
}

.tag {
    display: inline-block;
    background: #fff7ed;
    color: #c2410c;
    border: 1px solid #fed7aa;
    padding: 8px 15px;
    border-radius: 30px;
    font-size: 12px;
    font-weight: 700;
    margin-bottom: 25px;
}

.hero h1 {
    font-size: clamp(42px, 5vw, 65px);
    line-height: 1.12;
    letter-spacing: -2px;
    margin-bottom: 22px;
}

.hero h1 span {
    color: var(--blue);
}

.hero p {
    color: var(--muted);
    font-size: 17px;
    max-width: 500px;
    margin-bottom: 30px;
}

.btn {
    display: inline-block;
    background: var(--blue);
    color: white;
    padding: 13px 23px;
    border-radius: 7px;
    text-decoration: none;
    font-weight: 600;
    font-size: 14px;
    transition: .3s;
}

.btn:hover {
    background: #1d4ed8;
    transform: translateY(-3px);
}

.terminal {
    background: white;
    border: 1px solid var(--border);
    border-radius: 14px;
    box-shadow: 0 15px 40px #1e40af12;
    overflow: hidden;
}

.terminal-top {
    padding: 15px;
    background: #f8fafc;
    border-bottom: 1px solid var(--border);
    color: var(--muted);
    font-size: 13px;
}

.terminal-body {
    padding: 28px;
    font-family: Consolas, monospace;
    font-size: 14px;
    line-height: 2.2;
}

.command {
    color: var(--blue);
}

.success {
    color: #16a34a;
}

/* SLIDE 2 */

#stack {
    background: white;
}

.heading {
    text-align: center;
    margin-bottom: 45px;
}

.heading h2 {
    font-size: 38px;
    margin-bottom: 10px;
}

.heading h2 span {
    color: var(--blue);
}

.heading p {
    color: var(--muted);
}

.tech-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 22px;
}

.tech-card {
    padding: 28px;
    border: 1px solid var(--border);
    border-radius: 12px;
    background: white;
    transition: .3s;
}

.tech-card:hover {
    border-color: var(--blue);
    transform: translateY(-5px);
    box-shadow: 0 10px 30px #2563eb12;
}

.tech-card .icon {
    font-size: 30px;
    margin-bottom: 12px;
}

.tech-card h3 {
    font-size: 18px;
    margin-bottom: 7px;
}

.tech-card p {
    color: var(--muted);
    font-size: 13px;
}

/* SLIDE 3 */

#projects {
    background: #f8fafc;
}

.project-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 24px;
}

.project-card {
    background: white;
    border: 1px solid var(--border);
    border-radius: 13px;
    overflow: hidden;
    transition: .3s;
}

.project-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 30px #0f172a10;
}

.project-top {
    height: 135px;
    display: grid;
    place-items: center;
    background: #eff6ff;
    font-size: 48px;
}

.project-card:nth-child(2) .project-top {
    background: #fff7ed;
}

.project-card:nth-child(3) .project-top {
    background: #f5f3ff;
}

.project-info {
    padding: 24px;
}

.project-info h3 {
    font-size: 19px;
    margin-bottom: 10px;
}

.project-info p {
    color: var(--muted);
    font-size: 13px;
    margin-bottom: 18px;
}

.project-info a {
    color: var(--blue);
    font-size: 13px;
    font-weight: 700;
    text-decoration: none;
}

/* SLIDE 4 */

#about {
    background:
        radial-gradient(circle at 15% 80%, #fff1dc, transparent 30%),
        #ffffff;
    text-align: center;
}

.about-content {
    max-width: 700px;
    margin: auto;
}

.about-content h2 {
    font-size: 45px;
    margin-bottom: 18px;
}

.about-content h2 span {
    color: var(--blue);
}

.about-content p {
    color: var(--muted);
    font-size: 16px;
    margin-bottom: 28px;
}

.skills {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 12px;
    margin-bottom: 32px;
}

.skills span {
    padding: 9px 16px;
    border: 1px solid var(--border);
    border-radius: 25px;
    background: white;
    font-size: 13px;
    font-weight: 600;
}

.contact-links {
    display: flex;
    justify-content: center;
    gap: 15px;
    flex-wrap: wrap;
}

.contact-links a {
    color: var(--blue);
    text-decoration: none;
    font-weight: 600;
    font-size: 14px;
}

/* FOOTER */

footer {
    padding: 20px;
    background: var(--dark);
    color: #cbd5e1;
    text-align: center;
    font-size: 12px;
}

/* RESPONSIVE */

@media(max-width: 800px) {
    .navbar {
        width: 90%;
    }

    .menu {
        display: block;
    }

    nav {
        display: none;
        position: absolute;
        top: 75px;
        left: 0;
        width: 100%;
        background: white;
        flex-direction: column;
        gap: 0;
        border-bottom: 1px solid var(--border);
        padding: 12px 5%;
    }

    nav.active {
        display: flex;
    }

    nav a {
        padding: 12px;
    }

    .hero {
        grid-template-columns: 1fr;
        text-align: center;
        gap: 35px;
    }

    .hero p {
        margin-left: auto;
        margin-right: auto;
    }

    .tech-grid {
        grid-template-columns: repeat(2, 1fr);
    }

    .project-grid {
        grid-template-columns: 1fr;
    }

    .slide {
        padding: 105px 5% 50px;
    }
}

@media(max-width: 480px) {
    .hero h1 {
        font-size: 39px;
    }

    .tech-grid {
        grid-template-columns: 1fr;
    }

    .heading h2 {
        font-size: 30px;
    }

    .about-content h2 {
        font-size: 36px;
    }
}

</style>
</head>

<body>

<!-- NAVBAR -->

<header>
    <div class="navbar">

        <a href="#home" class="logo">
            <b>◆</b> Infra<span>Flow</span>
        </a>

        <button class="menu" id="menuBtn" aria-label="Toggle menu">
            ☰
        </button>

        <nav id="nav">
            <a href="#home">Home</a>
            <a href="#stack">Tech Stack</a>
            <a href="#projects">Projects</a>
            <a href="#about">About</a>
        </nav>

    </div>
</header>

<main>

<!-- SLIDE 1 : HOME -->

<section class="slide" id="home">

    <div class="container hero">

        <div>

            <div class="tag">
                DEVOPS & CLOUD ENGINEERING
            </div>

            <h1>
                Building the Future of
                <span>Cloud Infrastructure.</span>
            </h1>

            <p>
                Automating infrastructure, streamlining deployments
                and building scalable cloud solutions with modern
                DevOps technologies.
            </p>

            <a href="#projects" class="btn">
                Explore Projects →
            </a>

        </div>

        <div class="terminal">

            <div class="terminal-top">
                ● ● ● &nbsp; infraflow-terminal
            </div>

            <div class="terminal-body">

                <div class="command">$ terraform init</div>
                <div class="success">✓ Infrastructure initialized</div>

                <div class="command">$ docker build .</div>
                <div class="success">✓ Image built successfully</div>

                <div class="command">$ git push origin main</div>
                <div class="success">✓ Pipeline triggered</div>

                <div class="command">$ kubectl get pods</div>
                <div class="success">✓ Deployment checked</div>

            </div>

        </div>

    </div>

</section>

<!-- SLIDE 2 : TECH STACK -->

<section class="slide" id="stack">

    <div class="container">

        <div class="heading">
            <h2>My <span>Tech Stack</span></h2>
            <p>Tools and technologies powering modern DevOps.</p>
        </div>

        <div class="tech-grid">

            <div class="tech-card">
                <div class="icon">☁️</div>
                <h3>AWS</h3>
                <p>Cloud infrastructure and services.</p>
            </div>

            <div class="tech-card">
                <div class="icon">🏗️</div>
                <h3>Terraform</h3>
                <p>Infrastructure as Code automation.</p>
            </div>

            <div class="tech-card">
                <div class="icon">🐳</div>
                <h3>Docker</h3>
                <p>Application containerization.</p>
            </div>

            <div class="tech-card">
                <div class="icon">☸️</div>
                <h3>Kubernetes</h3>
                <p>Container orchestration.</p>
            </div>

            <div class="tech-card">
                <div class="icon">🚀</div>
                <h3>Jenkins</h3>
                <p>Continuous integration and delivery.</p>
            </div>

            <div class="tech-card">
                <div class="icon">🔀</div>
                <h3>GitHub Actions</h3>
                <p>Automated CI/CD workflows.</p>
            </div>

        </div>

    </div>

</section>

<!-- SLIDE 3 : ABOUT -->

<section class="slide" id="about">

    <div class="container about-content">

        <h2>About <span>InfraFlow</span></h2>

        <p>
            InfraFlow is a DevOps and Cloud Engineering portfolio
            showcasing my journey in cloud infrastructure,
            automation, CI/CD and modern deployment technologies.
            Focused on building reliable and scalable cloud solutions.
        </p>

        <div class="skills">
            <span>AWS Cloud</span>
            <span>Terraform</span>
            <span>Docker</span>
            <span>Kubernetes</span>
            <span>Jenkins</span>
            <span>Linux</span>
            <span>Git</span>
        </div>

        <a href="mailto:your-email@example.com" class="btn">
            Contact Me →
        </a>

        <br><br>

        <div class="contact-links">
            <a href="https://github.com/" target="_blank" rel="noopener noreferrer">GitHub ↗</a>
            <a href="https://linkedin.com/" target="_blank" rel="noopener noreferrer">LinkedIn ↗</a>
        </div>

    </div>

</section>

</main>

<footer>
    © 2026 InfraFlow | DevOps & Cloud Engineering
</footer>

<script>

const menuBtn = document.getElementById("menuBtn");
const nav = document.getElementById("nav");

menuBtn.addEventListener("click", () => {
    nav.classList.toggle("active");
    menuBtn.textContent =
        nav.classList.contains("active") ? "✕" : "☰";
});

document.querySelectorAll("#nav a").forEach(link => {
    link.addEventListener("click", () => {
        nav.classList.remove("active");
        menuBtn.textContent = "☰";
    });
});

</script>

</body>
</html>
HTML
EOF

  user_data_replace_on_change = true

  tags = {
    Name        = "${var.project_name}-ubuntu-web-server"
    Environment = var.environment
  }
}

# Elastic IP

resource "aws_eip" "web" {
  domain   = "vpc"
  instance = aws_instance.web.id

  tags = {
    Name = "${var.project_name}-eip"
  }
}