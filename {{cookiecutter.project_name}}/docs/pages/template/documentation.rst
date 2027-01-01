Documentation
=============

`We <https://github.com/wemake-services/meta>`_ write a lot of documentation.
Since we believe, that documentation is a crucial factor
which defines project success or failure.

Here's how we write docs for ``django`` projects.


Dependencies
------------

We are using ``sphinx`` as a documentation builder.
We use ``sphinx.ext.napoleon`` to write
pretty docstrings inside the source code.
We also use ``sphinx_autodoc_typehints`` to inject type annotations into docs.
We use `sphinxcontrib-mermaid <https://github.com/mgaitan/sphinxcontrib-mermaid>`_
to render diagrams.

We use ``pyproject.toml`` as the source of truth for our deps.
All docs-related packages are stored under ``docs`` extra.

To install them use:

.. code:: bash

  poetry install --with=docs

Docs are also built on every merge request in GitLab CI,
see the ``test-docs`` job in ``.gitlab-ci.yml``.


Structure
---------

We use a clear structure for this documentation.

- ``pages/template`` contains docs
  from `wemake-django-template <https://github.com/wemake-services/wemake-django-template>`_.
  These files should not be modified locally.
  If you have any kind of question or problems,
  just open an issue `on github <https://github.com/wemake-services/wemake-django-template/issues>`_
- ``pages/project`` contains everything related to the project itself.
  Usage examples, an auto-generated documentation from your source code,
  configuration, business, and project goals
- ``documents`` contains different non-sphinx documents
  like ``doc`` files, spreadsheets, and mockups

Please, do not mix it up.

How to structure project docs
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

It is a good practice to write a single ``rst`` document
for every single ``py`` file.
Obviously, ``rst`` structure fully copies the structure of your source code.
This way it is very easy to navigate through the docs,
since you already know the structure.

For each ``django`` application we tend to create
a file called ``index.rst`` which is considered
the main file for the application.

And ``pages/project/index.rst`` is the main file for the whole project.


Model schema
~~~~~~~~~~~~

:doc:`/pages/project/schema` shows a diagram of all models in ``server/``.
We use `orm-lens <https://github.com/FROWNINGdev/orm-lens>`_
(previously known as ``django-orm-lens``) to generate it from the source code
each time the docs are built, both locally and in CI.
The result is stored in ``docs/_build``, do not commit it.


How to contribute
-----------------

We enforce everyone to write clean and explaining documentation.
However, there are several rules about writing styling.


Useful plugins
--------------

Some ``sphinx`` plugins are not included, since they are very specific.
However, they are very useful:

- `sphinxcontrib-plantuml <https://github.com/sphinx-contrib/plantuml/>`_ - sphinx plugin to create UML diagrams
- `nbsphinx <https://github.com/spatialaudio/nbsphinx>`_ - sphinx plugin to embed ``ipython`` notebooks into your docs


Further reading
---------------

- `sphinx <http://www.sphinx-doc.org/en/stable/>`_
- `sphinx with django <https://docs.djangoproject.com/en/6.1/internals/contributing/writing-documentation/#getting-started-with-sphinx>`_
- `sphinx-autodoc-typehints <https://github.com/agronholm/sphinx-autodoc-typehints>`_
- `Architecture Decision Record (ADR) <https://github.com/joelparkerhenderson/architecture_decision_record>`_
- `adr-tools <https://github.com/npryce/adr-tools>`_
