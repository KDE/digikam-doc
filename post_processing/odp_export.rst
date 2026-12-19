.. meta::
   :description: The digiKam ODP Presentation Export
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, odp, presentation, export, impress, libreoffice, slideshow

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _odp_export:

:ref:`ODP Presentation Export <post_processing>`
==================================================

The **ODP Presentation Export** tool allows to generate a slideshow presentation from a selection of images and videos, in the `OpenDocument Presentation <https://en.wikipedia.org/wiki/OpenDocument>`_ format (ODP). This file format is standardized by the ISO/IEC 26300 specification and can be opened, played, and edited with `LibreOffice Impress <https://en.wikipedia.org/wiki/LibreOffice>`_ or any ODF-compliant office application.

.. figure:: images/export_odp_dialog.webp
    :alt:
    :align: center

    The digiKam LibreOffice Impress Export Dialog

The presentation file is generated directly by the tool: no office application needs to be installed on your computer. Each item is placed on its own slide, fitted to the slide size while preserving the aspect ratio, and an optional caption can be rendered below the item. A title page can be prepended to the presentation.

To start the tool, go to :menuselection:`Tools --> Create ODP Presentation`, or use the **Create ODP Presentation** icon from the **Tools** tab on the right side-bar. The dialog is pre-filled with the items currently selected in your collections. The top of the dialog hosts the list of items to export:

    - Use the **Add** button to fill the list with other items from your albums, tags, searches, and labels.

    - Use the **Remove** and **Clear** buttons to drop items from the list.

    - Use the **Move Up** and **Move Down** buttons to reorder the items: the slide order follows the list order.

    - Use the **Save** and **Load** buttons to store the list of items to a file and re-use it later.

.. note::

    RAW files are not supported by this tool and cannot be added to the list.

The **Settings** tab below the list hosts the presentation settings:

    - **Presentation Title**: The title of the presentation, displayed on the title page if this one is enabled.

    - **Slide Format**: The slide dimensions, using common aspect ratios: **16:9 Widescreen** (28.0 x 15.75 cm), **4:3 Standard** (25.4 x 19.05 cm), **3:2 Photo** (25.4 x 16.93 cm), and **A4 Landscape** (29.7 x 21.0 cm).

    - **Slide Caption**: The information rendered below each item in the slide: **No Caption**, **File Name**, **Date and Time**, or **Title or Comment** taken from the item properties recorded in the digiKam database.

    - **Slides Background**: The background color of the slides: **Dark** or **Light**. The caption color is adapted to remain legible on the selected background.

    - **Add a Title Page as First Slide**: Prepend a title page to the presentation, showing the presentation title.

    - **JPEG Compression**: The compression level used when images are transcoded to JPEG.

    - **Output File**: The destination presentation file, with the *.odp* extension.

Press the **Generate...** button to start the generation of the presentation. A progress bar is displayed in the dialog and the process can be canceled at any time. A message is displayed at the end of the process, either with the path of the generated file, or with the reason of a failure. The settings are saved in the dialog and restored at the next session.

.. note::

    - PNG and JPEG images are embedded in the presentation without re-encoding. Other image formats are decoded using the digiKam image loaders (including HEIF and AVIF), converted to the sRGB color space if necessary, and transcoded to JPEG with the selected compression level.

    - Video files are embedded as-is in the presentation and are not re-encoded: MOV, QT, MP4, M4V, MPG4, MP4V, AVI, MKV, WebM, MPG, MPE, WMV, and 3GP are supported. Each video is rendered in the slide as a media frame which can be played directly during the presentation, as if it was inserted by the office application.

The generated presentation is a self-contained file which can be edited afterwards with any ODF-compliant application.
