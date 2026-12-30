.. meta::
   :description: Using digiKam GPU Image Viewer
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, slide, gpu, Qt Quick, image viewer

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _opengl_viewer:

:ref:`GPU Image Viewer <slideshow_tools>`
===========================================

This tool is implemented with **Qt Quick** and previews a series of items using GPU-accelerated rendering. It uses the graphics backend provided by the platform instead of requiring OpenGL specifically. There is no configuration dialog. Calling this tool from :menuselection:`View --> GPU Image Viewer` opens the viewer in full-screen mode. Press :kbd:`F` to toggle full-screen mode.

.. note::

    This tool does not include an OSD (On Screen Display). Navigating between items is done with the keyboard and mouse.

.. figure:: videos/opengl_viewer.webp
    :width: 600px
    :alt:
    :align: center

    Screencast of the GPU Image Viewer

The keyboard and mouse actions used to navigate between items are:

- Item Access

    Previous Item:
        :kbd:`P` key
        :kbd:`Up` key
        :kbd:`PgUp` key
        :kbd:`Left` key
        Mouse wheel up

    Next Item:
        :kbd:`N` key
        :kbd:`Space` key
        :kbd:`Down` key
        :kbd:`PgDown` key
        :kbd:`Right` key
        Mouse wheel down

    Quit:
        :kbd:`Esc` key

- Item Display

    Toggle fullscreen to normal:
        :kbd:`f` key

    Toggle scroll-wheel action:
        :kbd:`c` key (either zoom or change image)

    Rotation:
        :kbd:`r` key

    Reset view:
        :kbd:`Z` key
        double click

    Original size:
        :kbd:`o` key

    Zooming:
        Move mouse in up-down-direction while pressing the right mouse button
        :kbd:`c` key and use the scroll-wheel
        :kbd:`+` and :kbd:`-` keys
        :kbd:`Ctrl` + scrollwheel

    Panning:
        Move mouse while pressing the left button

- Others

    Show help dialog:
        :kbd:`F1` key
