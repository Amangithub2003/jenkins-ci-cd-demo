#!/bin/bash
set -e

echo "Deploying application..."

ssh -o StrictHostKeyChecking=no -i /home/ubuntu/default-key.pem ubuntu@3.110.172.3 << 'EOF'
  cd /home/ubuntu/app || mkdir -p /home/ubuntu/app && cd /home/ubuntu/app

  # If repo not cloned yet, clone it. Otherwise, pull latest
  if [ ! -d ".git" ]; then
    git clone https://github.com/Amangithub2003/jenkins-ci-cd-demo.git .
  else
    git pull origin main
  fi

  # Install dependencies
  npm install

  # Restart or start app with pm2
  pm2 restart app || pm2 start app.js --name app
EOF

echo "Deployment completed!"


