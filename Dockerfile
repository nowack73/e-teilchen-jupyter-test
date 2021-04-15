# Specify parent image
ARG BASE_IMAGE=registry.git.rwth-aachen.de/jupyter/profiles/rwth-minimal
FROM ${BASE_IMAGE}

# Update conda base environment to match specifications in environment.yml
ADD environment.yml /tmp/environment.yml
RUN conda env update -p /opt/conda -f /tmp/environment.yml && \
    conda clean -a
