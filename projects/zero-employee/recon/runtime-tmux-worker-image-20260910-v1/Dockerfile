FROM zeo-ci-base:08bc43b48f88
COPY *.deb SHA256SUMS /tmp/zeo-pinned-debs/
RUN cd /tmp/zeo-pinned-debs && sha256sum -c SHA256SUMS && dpkg -i libevent-core-2.1-7_2.1.12-stable-8_arm64.deb libutempter0_1.2.1-3_arm64.deb tmux_3.3a-3_arm64.deb && test "$(dpkg-query -W -f='${Version}' tmux)" = '3.3a-3' && test "$(dpkg-query -W -f='${Version}' libevent-core-2.1-7)" = '2.1.12-stable-8' && test "$(dpkg-query -W -f='${Version}' libutempter0)" = '1.2.1-3' && test "$(tmux -V)" = 'tmux 3.3a' && dpkg --audit && rm -r /tmp/zeo-pinned-debs
