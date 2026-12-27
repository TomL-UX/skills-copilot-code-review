# Start MongoDB Development DB
./.devcontainer/startMongoDB.sh

# Start the web application so port 8000 is available in the browser
if curl --silent --fail --output /dev/null http://127.0.0.1:8000/; then
  echo "Mergington web application is already running."
else
  nohup python -m uvicorn src.app:app --reload --host 0.0.0.0 --port 8000 \
    > /tmp/mergington-webapp.log 2>&1 &
  echo "Mergington web application has been started on port 8000."
fi