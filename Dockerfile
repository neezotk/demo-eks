
FROM public.ecr.aws/docker/library/nginx:1.27-alpine
COPY <<EOF /usr/share/nginx/html/index.html
<!doctype html>
<html><head><meta charset="utf-8"><title>Demo EKS</title></head>
<body style="font-family:system-ui;display:grid;place-items:center;height:100vh;margin:0">
  <h1>Hello from EKS 🚀</h1>
  <p>If you see this, your CI/CD worked!</p>
</body></html>
EOF
CMD ["nginx", "-g", "daemon off;"]
