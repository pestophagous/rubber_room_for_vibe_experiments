FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Keep locales if you want the locale.gen/update-locale stuff further in this file
# Strongly recommend: locales, tzdata, lsb-release, iputils-ping
RUN apt-get update && \
  apt-get install -y \
  iputils-ping \
  git \
  locales \
  lsb-release \
  nano \
  tzdata

RUN  apt-get update && \
   apt-get install -y \
  apt-utils \
  bsdextrautils \
  curl \
  debconf-utils \
  file \
  imagemagick \
  pipx \
  python3 \
  python3-pip \
  tree


RUN sed -i '/en_US.UTF-8/s/^# //g' /etc/locale.gen && \
    locale-gen
RUN update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8


ENV LC_ALL=en_US.UTF-8
ENV LANG=en_US.UTF-8

# I want same timezone as my bare-metal host.
# This way, when programs generate timestamps in logs, I can more easily reconcile with host logs.
ENV TZ=America/Los_Angeles
RUN  ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ |  tee /etc/timezone

# Our "trick" isn't quite right, but it's "falling back" to what we want anyway:
# debconf: unable to initialize frontend:  Noninteractive
# debconf: (Bareword "Noninteractive" not allowed while "strict subs" in use at (eval 18) line 2.)
# debconf: falling back to frontend: Noninteractive
RUN echo 'debconf       debconf/frontend        select  Noninteractive' |  debconf-set-selections

# https://stackoverflow.com/questions/20635472/using-the-run-instruction-in-a-dockerfile-with-source-does-not-work
SHELL ["/bin/bash", "-c"]

RUN echo 'export PATH="$HOME/.local/bin:$PATH"' >>  /root/.bashrc

USER ubuntu
WORKDIR /home/ubuntu

RUN curl -fsSL https://claude.ai/install.sh | bash
ENV PATH="/home/ubuntu/.local/bin:${PATH}"

RUN echo 'export PATH="$HOME/.local/bin:$PATH"' >>  /home/ubuntu/.bashrc


# Supplied by build_image.sh, so that it always matches docker_args.bash
ARG ebh_other_dir
RUN mkdir -p "${ebh_other_dir:?build this image with build_image.sh}"
ENV ebh_other_dir=${ebh_other_dir}

ENV xxxxasdfab=cachebust
RUN git clone --branch=other_install https://github.com/pestophagous/endless_bash_history.git /tmp/ebh

RUN /tmp/ebh/bin/install.sh
