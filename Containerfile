# Both are passed in by the workflow, pinned by digest.
ARG BASE
ARG AKMODS

FROM ${AKMODS} AS akmods
FROM ${BASE}

COPY build.sh /tmp/build.sh
RUN --mount=type=bind,from=akmods,source=/rpms,target=/akmods \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    /bin/bash /tmp/build.sh && rm /tmp/build.sh

RUN bootc container lint
