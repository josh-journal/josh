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

Publish on GitHub Pages
-----------------------

The workflow ``.github/workflows/docs.yml`` builds the documentation with the
same command on every push to ``main`` that changes ``docs/`` and publishes it
with GitHub Pages; pull requests only build it. The one-time repository and
DNS setup for ``docs.josh-journal.online`` is described in :doc:`portainer`.
Once the site is live, set ``JOSH_DOCS_URL`` in the deployment so the
application links to it; until then it links to the ``docs/`` folder on
GitHub.

The root ``.readthedocs.yaml`` is kept so the project can also be imported
into Read the Docs if preferred. The address ``josh.readthedocs.io`` belongs to
another project.
