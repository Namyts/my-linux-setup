FROM local_work_default
ENV DEBIAN_FRONTEND=noninteractive
# Godot runtime libs, Xvfb for screenshots, Mesa for software rendering
RUN apt-get update && apt-get install -y --no-install-recommends \
	curl ca-certificates unzip \
	xvfb xauth \
	libgl1 libglu1-mesa libegl1 mesa-vulkan-drivers \
	libasound2t64 libpulse0 libfontconfig1 \
	libxcursor1 libxinerama1 libxrandr2 libxi6 libxkbcommon0 \
	&& rm -rf /var/lib/apt/lists/*
ARG GODOT_VERSION=4.7.2-stable
RUN curl -fsSL -o /tmp/godot.zip \
	https://github.com/godotengine/godot-builds/releases/download/${GODOT_VERSION}/Godot_v${GODOT_VERSION}_linux.x86_64.zip \
	&& unzip /tmp/godot.zip -d /tmp/godot \
	&& mv /tmp/godot/Godot_v${GODOT_VERSION}_linux.x86_64 /usr/local/bin/godot \
	&& chmod +x /usr/local/bin/godot \
	&& rm -rf /tmp/godot /tmp/godot.zip

WORKDIR /home/app
CMD ["sleep", "infinity"]