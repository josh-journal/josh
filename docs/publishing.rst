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

Publish on Read the Docs
------------------------

After committing and pushing these files to the JOSH repository:

1. Sign in to `Read the Docs <https://readthedocs.org/>`_ and connect the
   GitHub account or organization with access to the repository.
2. Import ``josh-journal/josh`` as a project and select the intended default
   branch and project name. Availability of a particular documentation URL is
   not guaranteed until the project is created.
3. Trigger a build and inspect its log. The root ``.readthedocs.yaml`` selects
   Python 3.12, installs ``docs/requirements.txt``, and treats Sphinx warnings
   as build failures.
4. Verify the published site and the automatic builds or webhook configured by
   Read the Docs for subsequent changes.

Publishing requires account access and has not been performed by adding these
files. See the `Read the Docs import guide
<https://docs.readthedocs.com/platform/stable/tutorial/>`_ for current
account and import steps.

The application currently links to the repository's ``docs/`` directory.
The address ``josh.readthedocs.io`` belongs to another project, not this
journal. Once JOSH's documentation has been published at a verified address,
update ``documentation_url`` in ``app/helpers/application_helper.rb`` and
redeploy the application. Do not assume the requested project name is available.
