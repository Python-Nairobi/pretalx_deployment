FROM python:3.11-slim

# Install system dependencies required by Pretalx (including Node.js)
RUN apt-get update && apt-get install -y \
    build-essential git libffi-dev libssl-dev gettext \
    libpq-dev libjpeg-dev locales nodejs npm \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Set up UTF-8 locales (A strict Pretalx requirement)
RUN sed -i -e 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen && locale-gen
ENV LANG en_US.UTF-8
ENV LC_ALL en_US.UTF-8

# Create an unprivileged user for security
RUN groupadd -g 999 pretalx && \
    useradd -r -u 999 -g pretalx -d /pretalx -m pretalx

# Create the data directory and set permissions before switching users
RUN mkdir -p /pretalx/data && chown pretalx:pretalx /pretalx/data

# Switch to the secure user
USER pretalx
WORKDIR /pretalx
ENV PATH="$PATH:/pretalx/.local/bin"

# Install the OFFICIAL Pretalx release directly from PyPI
RUN pip install --user -U pip setuptools wheel && \
    pip install --user pretalx gunicorn psycopg2-binary redis
