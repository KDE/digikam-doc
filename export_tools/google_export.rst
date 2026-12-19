.. meta::
   :description: digiKam Export to Google Web-Service
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, google, export

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _google_export:

:ref:`Export To Google <export_tools>`
======================================

.. contents::

Overview
--------

This tool allows the user to upload photos to the Google web services. Two online applications are supported: `Google Photo <https://en.wikipedia.org/wiki/Google_Photos>`_ and `Google Drive <https://en.wikipedia.org/wiki/Google_Drive>`_.

**Google Photos** is a photo sharing service that automatically analyzes photos, identifying various visual features and subjects. Users can search for anything in photos including faces and group similar ones together.

**Google Drive** allows users to store files in the cloud, synchronize files across devices, and share files. Users can change privacy settings for individual files and can search for items by describing its visual content, using natural language to find specific files.

.. important::

    digiKam is not currently compatible with the **Google Advanced Protection Program (GAPP)** account settings. This protection is designed for journalists and people who could be exposed to increased attacks. digiKam is compatible with a normal Google account.

    For a normal Google account, the number of files which can be downloaded at a single time is currently limited to 1000.

The tools can be used to upload an image collection from your computer to the remote Google server using the Internet. Use respectively the :menuselection:`Export --> Export to Google Photo` :kbd:`Ctrl+Alt+Shift+P` (Linux), :kbd:`Ctrl+Alt+Shift+P` (Windows), :kbd:`⌘⌥⇧P` (macOS) and by the :menuselection:`Export --> Export to Google Drive` :kbd:`Ctrl+Alt+Shift+D` (Linux), :kbd:`Ctrl+Alt+Shift+D` (Windows), :kbd:`⌘⌥⇧D` (macOS) menu entries to access these tools, or use the icons from the **Tools** tab in the Right sidebar.

.. warning::

    Google Photo is only suitable for showing images on the web, not as a backup solution. Google recompresses uploaded images and changes or removes image metadata, such as GPS.

Setup your Own Google Credentials
---------------------------------

Since digiKam 9.3.0, the Google tools no longer use the shared digiKam API key, which has
been blocked by Google for a long time without any way to fix this on our side
(see the `bug report <https://bugs.kde.org/show_bug.cgi?id=490397>`_). You must provide
your own **OAuth Client credentials** instead. These credentials are created online for
free with any Google account, and are used only by you: as your tools authenticate against
your own Google project, there is nothing left for Google to block.

Open the tool settings and fill the **Google Services** section with the **OAuth Client ID**
and the **OAuth Client Secret** obtained as follows:

#. Create a project at the `Google Cloud Console <https://console.cloud.google.com/>`_.
#. In **APIs & Services -> Library**, enable the **Google Photos Library API**,
   and/or the **Google Drive API**.
#. In **APIs & Services -> OAuth consent screen**, select the **External** type and the
   **Testing** mode, and add your own Google account as a **Test user**.
#. In **APIs & Services -> Credentials**, create an OAuth Client ID with the
   **Desktop application** type. No redirect URI registration is required: digiKam uses
   the local loopback address automatically.
#. Copy the **Client ID** and the **Client Secret** into the **Google Services** section
   of the tool settings, and log-in again with the **Change Account** button.

.. note::

    At login, Google displays an **app not verified** warning. This is expected while your
    project stays in the free **Testing** mode: use **Advanced -> Continue**. It does not
    affect the tool features.

.. note::

    The credentials are stored locally on your computer, and are shared by the Google
    Photos and the Google Drive tools.

Login to your Account
---------------------

Before the first login, you must set your own Google credentials as described in the previous section. Then, when accessing the tool for the first time you are taken through the process of obtaining a token which is used for authentication purposes. The following dialog will popup and a browser window will be launched so you can log into Google:

.. figure:: images/export_google_login.webp
    :alt:
    :align: center

    The Google Dialog to Select Account

After successful signup, digiKam will be allowed to send photos to the Google website. You will be presented with the following page on successful signup:

.. figure:: images/export_google_authorize.webp
    :alt:
    :align: center

    The Google Dialog to Authorize Application

Then, simply authorize the application and close the web browser. Returning to the host application dialog, you will see the interface used to upload photos to Google.

.. note::

    When the tool is invoked for second time, it will automatically remember the previous account.

Upload to your Account
----------------------

The upload dialogs for **Google Photo** and **Google Drive** uses nearly the same interface:

.. figure:: images/export_google_photo.webp
    :alt:
    :align: center

    The Google Photo Export Dialog

.. figure:: images/export_google_drive.webp
    :alt:
    :align: center

    The Google Drive Export Dialog

By default, the tool proposes to export the currently selected items from the icon-view. The **+** Photos button can be used to append more items onto the list.

With the **Album** options, you can select the online folder to store files to upload. You can create a **New Album** or **Reload** the list in the combo-box if the online contents have changed in the Google web interface.

If the **Resize photos before uploading** option is selected, the photos will be resized before transferring to Google. The values will be read from the **Maximum Dimension** combo-box, which can be used to adjust the maximum height. The width calculation will be done so as to maintain the aspect ratio.

With **Google Photo** uploader, a special option is available to **Write the photo ID to the source image**. The identification number used to upload to your Google account will be recorded in the XMP metadata of the file in your collection.

.. figure:: images/export_google_progress.webp
    :alt:
    :align: center

    The Google Export Uploading in Progress

Press **Start Upload** button to transfer items. You can click on the **Close** button to abort the uploading of photos.

Finally, you can view the uploaded photos by visiting the Google websites.

.. figure:: images/export_google_photo_stream.webp
    :alt:
    :align: center

    The Google Photo Online Account Displaying the Uploaded Contents

.. figure:: images/export_google_drive_stream.webp
    :alt:
    :align: center

    The Google Drive Online Account Displaying the Uploaded Contents
