FROM zeo-ci-base:08bc43b48f88
COPY requirements.txt /opt/zeo-ci/requirements.txt
RUN uv venv --python /usr/bin/python3 /opt/zeo-ci/python && uv pip install --python /opt/zeo-ci/python/bin/python --require-hashes -r /opt/zeo-ci/requirements.txt
COPY zero_employee-0.12.0-py3-none-any.whl /opt/zeo-ci/
RUN uv pip install --python /opt/zeo-ci/python/bin/python --no-deps /opt/zeo-ci/zero_employee-0.12.0-py3-none-any.whl
COPY org-gate.py /opt/zeo-ci/org-gate.py
ENV PATH="/opt/zeo-ci/python/bin:${PATH}"
