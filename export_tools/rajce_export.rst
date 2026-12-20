.. meta::
   :description: digiKam Export to Rajce Web-Service
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, rajce, export

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _rajce_export:

:ref:`Export To Rajce <export_tools>`
=====================================

.. contents::

Overview
--------

This tool allows the user to upload photos to the `Rajce <https://rajce.idnes.cz/>`_ photo sharing service.

Rajce.net is a Czech photo sharing service where users can store their images in online photo albums, and share them with their family and friends. The free account provides a limited storage, and premium accounts extend the capacities.

The tool can be used to upload a selection of images from your collections to a Rajce.net photo album using the Internet. Use the :menuselection:`Export --> Export to Rajce.net` :kbd:`Ctrl+Alt+Shift+J` (Linux), :kbd:`Ctrl+Alt+Shift+J` (Windows), :kbd:`⌘⌥⇧J` (macOS) menu entry to access this tool.

.. figure:: images/export_rajce_dialog.webp
    :alt:
    :align: center

    The Rajce Export Tool Dialog

Login to your Account
---------------------

When accessing the tool for the first time, you are asked for your Rajce.net account credentials: the **Login** and **Password** of your account, created on the Rajce.net website.

.. note::

    The password is transferred as an MD5 hash, as required by the Rajce.net web service, and is never stored by digiKam in clear text.

After a successful login, the tool displays your account nickname at the top of the dialog and the list of your online albums. The **Change User** button can be used to disconnect and log with another Rajce.net account.

Using the Export Tool
---------------------

The tool proposes to export the currently selected items from the icon-view. The **+** Photos button can be used to append more items to the list.

With the **Album** options, you can select the online album to store the files to upload. You can create a **New Album** with a **Title**, a **Description**, and a **Visibility** setting (uncheck the **Public** option to create a hidden album), or **Reload** the list in the combo-box if the online contents have changed in the Rajce.net web interface.

The **Maximum Dimension** and the **JPEG Quality** settings are used to adjust the size and the compression of the photos before transferring to Rajce.net. The width calculation will be done so as to maintain the aspect ratio. By default, the maximum dimension is set to the limit of your Rajce.net account, as reported by the service at login.

Press the **Start Upload** button to transfer the items. The progress bar displays the current operation and the errors reported by the service, such as an invalid login name or an expired session. You can click on the **Close** button to abort the uploading of the photos.

Finally, you can view the uploaded photos by visiting the Rajce.net website.
