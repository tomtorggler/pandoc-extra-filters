FROM pandoc/extra:latest-ubuntu

# Diagram filter dependencies
RUN apt-get update && apt-get install -y graphviz openjdk-17-jre plantuml

# Diagram Lua filter
ENV PANDOC_DATA_HOME=/usr/local/share/pandoc
RUN wget -qO ${PANDOC_DATA_HOME}/filters/diagram.lua \
    https://raw.githubusercontent.com/pandoc-ext/diagram/main/_extensions/diagram/diagram.lua
