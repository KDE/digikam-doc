.. meta::
   :description: digiKam Export to Nextcloud Web-Service
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, nextcloud, owncloud, webdav, export, self-hosted

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _nextcloud_export:

:ref:`Export To Nextcloud <export_tools>`
==========================================

This tool allows the user to upload photos to a `Nextcloud <https://nextcloud.com/>`_ server.

Nextcloud is an open source, self-hosted file hosting platform: you run the server yourself, on your own hardware or with a hosting provider, and this tool connects digiKam to that server so the photos you manage in digiKam can be published to your own cloud. The tool speaks plain WebDAV with the server, using the standard ``remote.php/dav/files/<username>/`` end point, so no API key or application registration is needed. The same WebDAV end point is exposed by `ownCloud <https://owncloud.com/>`_ Server 10, and the tool works with it as well.

The tool can be used to upload a selection of images from your collection to the remote server using the Internet or your local network.

.. figure:: images/export_nextcloud_dialog.webp
    :alt:
    :align: center

    The NextCloud Export Tool Dialog

When accessing the tool from the :menuselection:`Export --> Export to Nextcloud` menu entry, the main tool dialog will appear. The first stage is to connect to your server. Press the **Change Account** button and the following dialog will pop up to enter the connection settings:

* **Server URL**: the full address of your Nextcloud server, with the scheme, for example ``https://cloud.example.net`` or ``https://cloud.example.net/nextcloud`` if the server lives in a sub-directory. The address of the WebDAV end point itself is also accepted. If no scheme is given, ``https://`` is assumed.

* **Username** and **Password**: your account credentials on the server.

.. note::

    If your account is protected by two-factor authentication, use an **application password** generated in your Nextcloud *Security* settings instead of the account password. The tool remembers the settings and uses them automatically at the next sessions.

After a successful login, the tool loads the whole remote folder hierarchy in the **Remote Folders** view. Select the folder which will receive the uploaded files. The **New Folder** button creates a folder below the selected one, and **Reload** refreshes the list if the remote contents have been changed in the Nextcloud web interface.

By default, the tool proposes to export the currently selected items from the icon-view. The **+** Photos button can be used to append more items to the list.

The **Options** group controls the transfer:

* **Re-create digiKam album folder structure**: when checked, each item is uploaded below the selected remote folder, following the hierarchy of the digiKam album it belongs to, so each album maps to a remote folder. The missing remote folders are created automatically during the transfer.

* **Overwrite existing files on the server**: when unchecked, the tool checks first if the remote file already exists and skips the upload with a message instead of replacing it.

* **Resize photos before uploading**: the photos are resized before the transfer, using the **Maximum width**, **Maximum height** and **Resized JPEG quality** settings. The aspect ratio is preserved, and the metadata of the original file is restored in the resized version.

Press the **Start Upload** button to transfer the items. A progress bar follows the transfer, and the **Cancel** button aborts it. Finally, you can view the uploaded photos by visiting the Nextcloud web interface, where they appear in the Files application, ready to be shared or organized.
