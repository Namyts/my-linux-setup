FROM ubuntu

RUN apt update && apt install -y curl git

RUN curl https://cursor.com/install -fsS | bash
ENV PATH="/root/.local/bin:${PATH}"

RUN mkdir -p /home/app
WORKDIR /home/app

CMD ["sleep", "infinity"]