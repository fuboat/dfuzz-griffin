# syntax=docker/dockerfile:1.3-labs

FROM oceanbase/oceanbase-ce:4.1.0.0 AS oceanbase_installed

COPY scripts/_oceanbase_install_in_ob_image.sh /_run
RUN --security=insecure /_run 

