Writing and publishing this documentation
=========================================

The documentation lives in ``docs/`` and uses Sphinx. Pages linked from the
table of contents in ``docs/index.rst`` use reStructuredText or Markdown
through MyST. Edit pages in the repository and review changes as part of the
normal Git workflow. The conflict-of-interest policy is maintained directly in
``docs/COI.md``. Clearly mark unapproved
editorial material as draft and do not publish secrets or personal data.

Build locally
-------------

Use Python 3.12 and create an isolated environment:

.. code-block:: sh

   python3 -m venv .venv-docs
   source .venv-docs/bin/activate
   python -m pip install -r docs/requirements.txt
   sphinx-build -n -W -b html docs docs/_build/html

Open ``docs/_build/html/index.html`` in a browser. On Windows, activate the
environment with ``.venv-docs\Scripts\activate`` instead. The environment
and generated HTML are local artifacts, not files to commit.

Published documentation
-----------------------

The documentation is published with GitHub Pages at
https://josh-journal.github.io/josh/. Check that the published site updates
after documentation changes are pushed.

The application links to this address by default (``docs_url`` in
``config/settings-production.yml``); set ``JOSH_DOCS_URL`` in the deployment
to override it. The root ``.readthedocs.yaml`` is kept so the project can also
be built on Read the Docs.
