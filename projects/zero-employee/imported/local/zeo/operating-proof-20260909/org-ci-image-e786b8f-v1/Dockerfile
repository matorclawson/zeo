FROM sha256:08bc43b48f881f67e27f156d0942506fe4bbd3d876779b5e3365f646ac3b803f
COPY requirements.txt /opt/zeo-ci/requirements.txt
RUN uv pip install --system --require-hashes -r /opt/zeo-ci/requirements.txt
COPY zero_employee-0.12.0-py3-none-any.whl /opt/zeo-ci/
RUN uv pip install --system --no-deps /opt/zeo-ci/zero_employee-0.12.0-py3-none-any.whl
COPY org-gate.py /opt/zeo-ci/org-gate.py
