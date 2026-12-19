# -*- coding: utf-8 -*-

# Configuration file for the Sphinx documentation builder.
#
# This file only contains a selection of the most common options. For a full
# list see the documentation:
# https://www.sphinx-doc.org/en/master/usage/configuration.html

# -- Path setup --------------------------------------------------------------

# If extensions (or modules to document with autodoc) are in another directory,
# add these directories to sys.path here. If the directory is relative to the
# documentation root, use os.path.abspath to make it absolute, like shown here.
#
# import os
# import sys
# sys.path.insert(0, os.path.abspath('.'))

# -- Project information -----------------------------------------------------

project = 'Journal of Open Source Hardware'
copyright = 'JOSH'
author = 'JOSH contributors'

# The short X.Y version
version = ''
# The full version, including alpha/beta/rc tags
release = ''

# -- General configuration ---------------------------------------------------

# Add any Sphinx extension module names here, as strings. They can be
# extensions coming with Sphinx (named 'sphinx.ext.*') or your custom
# ones.
extensions = [
    'sphinx.ext.mathjax',
    'myst_parser',
    'sphinx_rtd_theme',
    'sphinx_reredirects',
]

# Add any paths that contain templates here, relative to this directory.
templates_path = ['_templates']

# The master toctree document.
master_doc = 'index'

# List of patterns, relative to source directory, that match files and
# directories to ignore when looking for source files.
# This pattern also affects html_static_path and html_extra_path.
exclude_patterns = ['_build', 'Thumbs.db', '.DS_Store', 'templates']

# -- Options for HTML output -------------------------------------------------

# The name of the Pygments (syntax highlighting) style to use.
# pygments_style = 'sphinx'

# The theme to use for HTML and HTML Help pages.  See the documentation for
# a list of builtin themes.
#
html_theme = 'sphinx_rtd_theme'

# Add any paths that contain custom static files (such as style sheets) here,
# relative to this directory. They are copied after the builtin static files,
# so a file named "default.css" will overwrite the builtin "default.css".
html_static_path = []
html_favicon = '../public/favicon.ico'
html_css_files = []

# -- Options for HTMLHelp output ---------------------------------------------

# Output file base name for HTML help builder.
htmlhelp_basename = 'JOSHdoc'


# -- Options for LaTeX output ------------------------------------------------

latex_elements = {
    # The paper size ('letterpaper' or 'a4paper').
    #
    # 'papersize': 'letterpaper',

    # The font size ('10pt', '11pt' or '12pt').
    #
    # 'pointsize': '10pt',

    # Additional stuff for the LaTeX preamble.
    #
    # 'preamble': '',

    # Latex figure (float) alignment
    #
    # 'figure_align': 'htbp',
}

# Grouping the document tree into LaTeX files. List of tuples
# (source start file, target name, title,
#  author, documentclass [howto, manual, or own class]).
latex_documents = [
    (master_doc, 'JOSH.tex', 'JOSH Documentation',
     'JOSH contributors', 'manual'),
]


# -- Options for manual page output ------------------------------------------

# One entry per manual page. List of tuples
# (source start file, name, description, authors, manual section).
man_pages = [
    (master_doc, 'josh', 'JOSH Documentation',
     [author], 1)
]


# -- Options for Texinfo output ----------------------------------------------

# Grouping the document tree into Texinfo files. List of tuples
# (source start file, target name, title, author,
#  dir menu entry, description, category)
texinfo_documents = [
    (master_doc, 'JOSH', 'JOSH Documentation',
     author, 'JOSH', 'Documentation for the Journal of Open Source Hardware.',
     'Miscellaneous'),
]


# -- Extension configuration -------------------------------------------------
myst_heading_anchors=3
myst_enable_extensions = [
    "attrs_inline",
    "linkify",
    "strikethrough",
    "colon_fence",
    "tasklist",
]

# Pages that moved in the December 2026 restructuring. Old links (from the
# website, the editorial bot and review issues) redirect to the new pages.
redirects = {
    "scope": "about/aims-and-scope.html",
    "positioning": "about/landscape.html",
    "policies": "about/ethics.html",
    "COI": "about/conflicts-of-interest.html",
    "CODE_OF_CONDUCT": "about/code-of-conduct.html",
    "editorial-status": "about/status.html",
    "submitting": "authors/index.html",
    "licensing": "authors/licensing-and-archiving.html",
    "templates/hardware-metapaper": "../authors/paper-template.html",
    "templates/hardware-dataset": "../authors/paper-template.html",
    "templates/hardware-protocol": "../authors/paper-template.html",
    "templates/hardware-review": "../authors/paper-template.html",
    "reviewer_guidelines": "reviewers/index.html",
    "review_criteria": "reviewers/review-criteria.html",
    "hardware-pilot": "reviewers/review-criteria.html",
    "editing": "editors/index.html",
    "editorial_workflow": "editors/workflow.html",
    "expressions/author-expression-of-interest": "../join.html",
    "expressions/editor-expression-of-interest": "../join.html",
    "expressions/reviewer-expression-of-interest": "../join.html",
    "getting-started": "developers/getting-started.html",
    "testing": "developers/testing.html",
    "portainer": "developers/portainer.html",
    "operations": "developers/operations.html",
    "publishing": "developers/publishing.html",
    "architecture": "developers/architecture.html",
    "deployment_plan": "developers/deployment_plan.html",
    "CONTRIBUTING": "about/governance.html",
}
