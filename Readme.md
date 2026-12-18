# EMRT ESD Plone Image

[![Docker]( https://dockerbuildbadges.quelltext.eu/status.svg?organization=eeacms&repository=plone-emrt)](https://hub.docker.com/r/eeacms/plone-emrt/builds)

## Installation and usage

This image extends [`plone/plone-backend`](https://6.docs.plone.org/install/containers/images/backend.html#extending-from-this-image) (version set by `PLONE_VERSION` in the `Dockerfile`) and installs during the build the packages in `requirements.txt`, at the versions pinned in `constraints.txt`.

Each build also applies Debian security updates.

## Source code

  - [github.com](http://github.com/eea/eea.docker.plone-emrt)

See [EMRT Orchestration](https://github.com/eea/eea.docker.www-emrt) for deployment usage.
