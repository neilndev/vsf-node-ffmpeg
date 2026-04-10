# Lấy năm và quý hiện tại
YEAR=$(date +%y)
QUARTER=2
TAG="alpine-$YEAR.$QUARTER"
DOCKER_HUB_USERNAME="neilndev"
echo "Sẽ build bằng tag: $TAG"

# Build image
docker build -t $DOCKER_HUB_USERNAME/vsf-node-ffmpeg:$TAG -f Dockerfile . || { echo "Docker build failed. Exiting."; exit 1; }

# Đăng nhập vào docker.io (nếu chưa đăng nhập)
docker login -u $DOCKER_HUB_USERNAME

# Push image lên docker.io
docker push $DOCKER_HUB_USERNAME/vsf-node-ffmpeg:$TAG
