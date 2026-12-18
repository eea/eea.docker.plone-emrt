# syntax=docker/dockerfile:1

ARG PLONE_VERSION=6.2.4

FROM plone/plone-backend:${PLONE_VERSION}

LABEL maintainer="EEA: IDM2 B-Team <eea-edw-b-team-alerts@googlegroups.com>" \
      org.opencontainers.image.source="https://github.com/eea/eea.docker.plone-emrt"

WORKDIR /app

COPY constraints.txt /app/project-constraints.txt
COPY requirements.txt /app/requirements.txt

ENV PIP_DISABLE_PIP_VERSION_CHECK=1

# Debian security updates are applied on every build; the plone/plone-backend
# base image is not rebuilt as often.
# A pin in constraints.txt that overrides a package the base image already
# installed must also be named in the second pip install line, otherwise the
# base image's version is kept.
# Everything under /app/lib is owned by plone, so zope.i18n can compile the
# add-ons' translations at startup (Plone runs as plone).
RUN apt-get update \
  && apt-get upgrade -y --no-install-recommends \
  && apt-get install -y --no-install-recommends git gcc \
  && /app/bin/pip install --no-cache-dir \
    --constraint /app/constraints.txt \
    horse-with-no-namespace \
  && /app/bin/pip install --no-cache-dir \
    --constraint /app/project-constraints.txt \
    --requirement /app/requirements.txt \
  && find /app/lib -not -user plone -exec chown plone:plone {} \+ \
  && apt-get purge -y --auto-remove git gcc \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*
