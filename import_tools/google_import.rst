.. meta::
   :description: digiKam Import from Google Web-Service
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, google, impport

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _google_import:

:ref:`Import from Google <import_tools>`
========================================

.. contents::

Overview
--------

This tool uploads photos to, and imports photos from, the `Google Photo <https://en.wikipedia.org/wiki/Google_Photos>`_ web service.

**Google Photos** is a photo sharing service that automatically analyzes photos, identifying various visual features and subjects. Users can search for anything in photos including faces and group similar ones together.

The tool can be used to download files from the remote Google Photo server to the image collections on your computer using the Internet. Use the :menuselection:`Import --> Import from Google Photo...` :kbd:`Alt+Shift+P` (Linux), :kbd:`Alt+Shift+P` (Windows), :kbd:`⌥⇧P` (macOS) menu entry to access to this tool, or use the icon from the **Tools** tab in the Right Sidebar.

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

Before the first login, you must set your own Google credentials as described in the previous section. Then, when accessing the tool for the first time you are taken through the process of obtaining a token which is used for authentication purposes. The following dialog will popup and a browser window will be launched to help you log in to Google:

.. figure:: images/import_google_login.webp
    :alt:
    :align: center

    The Google Dialog to Select Account

After successful signup, digiKam will be allowed to send photos to the Google website. You will be presented with the following page on successful signup:

.. figure:: images/import_google_authorize.webp
    :alt:
    :align: center

    The Google Dialog to Authorize Application

Then, simply authorize the application and close the web browser. Returning to the host application dialog, you will see the interface used to upload photos to Google.

.. note::

    When the tool is invoked for a second time, it will automatically remember the previous account.

Download from your Account
--------------------------

The download dialog for **Google Photo** web-service is presented below:

.. figure:: images/import_google_photo_dialog.webp
    :alt:
    :align: center

    The Google Photo Import Dialog

With the **Album** options, you can select the online folder to get files to download. You can **Reload** the list in the combo-box if the online contents have changed in the Google web interface.

The hierarchy of physical **Albums** in your collection are shown at the bottom of the main dialog. Specify the target Album where the files should be imported, or press the **New Album** button to create a new album for the downloaded files.

Press the **Start Download** button to transfer the photos. You can click on the **Close** button to abort the transfer.
