FROM archlinux:latest AS ai_sbx

RUN pacman -Syu --noconfirm \
    opencode \
    aws-cli-v2 \
    curl \
    git \
    github-cli \
    openssl \
    python \
    base-devel \
    less

RUN useradd --create-home --shell /bin/bash builder \
    && printf 'builder ALL=(ALL) NOPASSWD: /usr/bin/pacman\n' > /etc/sudoers.d/aur-builder \
    && chmod 440 /etc/sudoers.d/aur-builder \
    && sudo -u builder git clone https://aur.archlinux.org/yay-bin.git /home/builder/yay-bin \
    && sudo -u builder bash -c 'cd /home/builder/yay-bin && makepkg -si --noconfirm' \
    && sudo -u builder yay -S --noconfirm --needed antigravity-cli basedpyright-bin \
    && agy --version \
    && basedpyright --version \
    && rm /etc/sudoers.d/aur-builder \
    && rm -rf /home/builder/yay-bin /home/builder/.cache/yay

COPY .bashrc /root/.bashrc
COPY prompts /root/.config/opencode/prompts
COPY opencode.json /root/.config/opencode/opencode.json
COPY agy/AGENTS.md /root/.gemini/AGENTS.md
COPY agy/settings.json /root/.gemini/antigravity-cli/settings.json
COPY github-app-token.py /usr/local/bin/github-app-token
COPY gh.sh /usr/local/bin/gh
COPY git-credential-github-app.sh /usr/local/bin/git-credential-github-app

RUN chmod +x /usr/local/bin/github-app-token \
    /usr/local/bin/gh /usr/local/bin/git-credential-github-app \
    && git config --system credential.https://github.com.helper github-app \
    && git config --system user.name Ares1605 \
    && git config --system user.email aresstav04@gmail.com

ENV AGY_CLI_DISABLE_AUTO_UPDATE=1

ARG HOST_UID
ARG HOST_GID
RUN groupadd --non-unique --gid "$HOST_GID" sandbox \
    && useradd --non-unique --uid "$HOST_UID" --gid "$HOST_GID" --no-create-home --home-dir /root --shell /bin/bash sandbox \
    && mkdir -p /root/projs \
    && chown -R sandbox:sandbox /root

USER sandbox
ENV HOME=/root
WORKDIR /root/projs

CMD ["opencode", "serve", "--service"]
