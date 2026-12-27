FROM mcr.microsoft.com/dotnet/sdk:11.0
USER root
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash ca-certificates curl git iproute2 tini unzip \
    && rm -rf /var/lib/apt/lists/* \
    && useradd -m -d /home/container -s /bin/bash container
ENV HOME=/home/container USER=container DOTNET_CLI_HOME=/home/container \
    DOTNET_CLI_TELEMETRY_OPTOUT=1 DOTNET_NOLOGO=1
COPY --chmod=755 entrypoint.sh /entrypoint.sh
USER container
WORKDIR /home/container
ENTRYPOINT ["/usr/bin/tini","-g","--","/entrypoint.sh"]
CMD ["dotnet","--info"]
