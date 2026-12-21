build-image:
	docker build -t 3sp .
Install-Trivy:
	aquasecurity/setup-trivy@v0.2.3
Trivy-test:
	trivy image --severity CRITICAL --ignore-unfixed 3sp
smoke:
	docker run -d -p 8080:8080 --name 3SP --read-only --cap-drop=ALL --security-opt=no-new-privileges --memory=128m 3sp 
	sleep 3
	docker ps -a
	curl -v http://localhost:8080/ || (docker logs 3SP && docker inspect 3SP && exit 1)
clean:
	docker rm -f 3SP || true