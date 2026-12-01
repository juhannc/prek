# SPDX-FileCopyrightText: 2025 Johann Christensen
#
# SPDX-License-Identifier: MIT
ARG PYTHON_VERSION=latest
FROM python:${PYTHON_VERSION}

RUN apt-get update && apt-get install --no-install-recommends -y \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

RUN set -eux; \
    curl --proto '=https' --tlsv1.2 -LsSf -o /tmp/prek-installer.sh https://github.com/j178/prek/releases/latest/download/prek-installer.sh; \
    for attempt in 1 2 3 4 5; do \
        if sh /tmp/prek-installer.sh; then \
            break; \
        fi; \
        if [ "$attempt" -eq 5 ]; then \
            exit 1; \
        fi; \
        sleep "$((attempt * 2))"; \
    done; \
    mv /root/.local/bin/prek /usr/bin/prek
