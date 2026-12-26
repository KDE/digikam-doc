.. meta::
   :description: digiKam Import From Digital Scanner
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, scanner, import, ocr, tesseract

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _scanner_import:

:ref:`Import From Scanner <import_tools>`
=========================================

This tool can scan images using a flatbed scanner. The scanners are driven through the native scanner backends of the platforms: the `SANE Library <http://sane-project.org/>`_ on Linux and the other Unix platforms, the Windows Image Acquisition backend under Windows, and the ImageCapture framework under MacOS. The network scanners answer through the native discovery of the platforms: the Web Services on Devices discovery under Windows, the eSCL announcement under MacOS. It can save scanned images into all of the main image formats that digiKam supports, and can optionally recognize text in the saved images with OCR.

.. note::

    On the Unix platforms, you can check the status of your scanner support from the SANE project website by using `this manufacturers list <http://www.sane-project.org/sane-mfgs.html>`_. Under Windows and MacOS, the scanner support follows the device support of the platform itself.

If the selected scanner cannot be opened, or if no default scanner is provided, a scanner selection dialog is displayed. Select the scanner to be used and press **OK** to open the scanner. Pressing **Cancel** will exit the tool.

In the case where no device is found, check that the scanner is plugged in or switched on. The **Reload device list** can be used to reload the list of scanners.

.. figure:: images/scanner_error_dialog.webp
    :alt:
    :align: center

    The Scanner Import Error Dialog

.. note::

    Not all drivers or backends support the Reload feature. In this case, quit the tool, connect your scanner and restart digiKam.

The **Scanner** tab presents three sets of scan options: Basic, Advanced, and Scanner Specific. The **Basic Options** tab contains the most common parameters that the scanner backends provide.

.. figure:: images/scanner_basic_options.webp
    :alt:
    :align: center

    The Basic Options View from Scanner Import Dialog

The **Advanced Options** tab contains the analog gamma tables, along with some less common options.

.. figure:: images/scanner_advanced_options.webp
    :alt:
    :align: center

    The Advanced Options View from Scanner Import Dialog

The **Scanner Specific Options** tab contains all of the scanner specific options. The options listed here depend on the parameters supported by your scanner driver. The scanner import dialog should be able to display most of the parameter types that the backends provide.

.. note::

    The native WIA and ImageCapture backends of the Windows and MacOS platforms currently expose a smaller set of scanner options than the SANE backend: the Scanner Specific Options tab can be sparse on these platforms, and some of the Basic and Advanced options can be absent there.

.. figure:: images/scanner_specific_options.webp
    :alt:
    :align: center

    The Specific Options View from Scanner Import Dialog

The settings area in the Scanner Import Dialog can be collapsed or expanded by clicking on the little arrow on top of the options splitter. The collapser can overlap the preview area, but fades away when the mouse cursor moves out of the collapser.

Click on the **Scan** button to scan the entire image.

.. figure:: images/scanner_scan_preview.webp
    :alt:
    :align: center

    The Digital Preview from Scanner Import Dialog

To scan a selected portion of an image, first click the **Preview** button to perform a quick preview scan. Then select the part of the scan area to perform the final scan, before clicking the Scan button. The progress of the scan will be displayed.

Sometimes you need only specific parts of an image. Instead of scanning the whole picture and then using the Image Editor to save different parts of the image into separate files, you can use the multiple selection feature of the tool.

.. figure:: images/scanner_scan_multisel.webp
    :alt:
    :align: center

    The Multiple Selection over Preview from Scanner Import Dialog

Scan a preview and then use the left mouse button to select the first part of the image from the preview. Hover over the selected area with the mouse cursor and click on the **Green Plus** button to select the area. Selected areas are indicated by a red border. Now select the next parts of the image in the same way.

To remove a single selection, hover over the area with the mouse cursor and click on the **Red Minus** button. All selections in the preview can be removed by selecting the **Clear Selections** item from the context menu displayed by clicking the right mouse button.

If you place two separate images or photos on your scanner and run a preview scan, the tool will automatically preselect the different areas.

Once satisfied with the selected areas, start the final batch scan to scan all the selections. The selected parts of the image are scanned and saved separately into different files.

Optical Character Recognition (OCR)
-----------------------------------

The **OCR** tab configures optional optical character recognition with `Tesseract <https://en.wikipedia.org/wiki/Tesseract_(software)>`_. OCR is disabled by default and runs after each scanned image has been saved, as a post-processing operation independent of the scanner backend.

Check **Enable OCR after scanning** to recognize text in subsequently saved pages. The tab provides **Language**, **Segmentation mode**, **Engine mode**, and **Resolution (DPI)** settings. Tesseract and the required language modules must be installed on the system. The binary detection area reports whether the program is available.

The **Store OCR result in** options select the output destinations:

    - **Text sidecar file**: write the recognized text to a text file next to the scanned image.
    - **Metadata comment**: write the recognized text to the image comment metadata. This replaces the existing comment.

Pages are processed sequentially. The scanned image is imported even if recognition fails. Unlike the standalone batch tool, this tab does not provide text review or online translation. See :ref:`OCR Text Converter <ocrtext_converter>` for more information about the Tesseract options and batch OCR.
