.. meta::
   :description: digiKam Export to Facebook Web-Service
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, facebook, export

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _facebook_export:

:ref:`Export To Facebook <export_tools>`
=========================================

.. contents::

Overview
--------

This tool allows the user to upload photos to the `Facebook <https://en.wikipedia.org/wiki/Facebook>`_ social network.

Facebook is an online social media service where users can share photos and messages with their friends, and organize the images in online photo albums.

The tool can be used to upload a selection of images from your collections to a Facebook photo album using the Internet. Use the :menuselection:`Export --> Export to Facebook` :kbd:`Ctrl+Alt+Shift+F` (Linux), :kbd:`Ctrl+Alt+Shift+F` (Windows), :kbd:`⌘⌥⇧F` (macOS) menu entry to access this tool.

.. warning::

    Facebook recompresses the uploaded images and changes or removes image metadata, such as GPS. The tool is only suitable for showing images on the web, not as a backup solution.

.. figure:: images/export_facebook_dialog.webp
    :alt:
    :align: center

    The Facebook Export Tool Dialog

Setup your Own Facebook Application Credentials
------------------------------------------------

Since digiKam 9.3.0, the Facebook tool no longer uses the shared digiKam application, which has been blocked by Facebook for a long time without any way to fix this on our side (see the `bug report <https://bugs.kde.org/show_bug.cgi?id=182838>`_). You must provide your own **Facebook application credentials** instead. These credentials are created online for free with any Facebook account, and are used only by you: as the tool authenticates against your own application, there is nothing left for Facebook to block.

Open the tool settings and fill the **Facebook** section with the **App ID** and the **App Secret** obtained as follows:

#. Create an application at the `Facebook developers portal <https://developers.facebook.com/apps>`_
   (use the **None** or the **Business** application type, no special product is required).
#. Add the **Facebook Login** product to this application. In its **Settings** section, add
   ``http://localhost:8000/`` to the **Valid OAuth Redirect URIs**.
#. In **Settings -> Basic**, copy the **App ID** and the **App Secret** into the **Facebook** section
   of the tool settings, and log-in again.

.. note::

    While your application stays in the **Development** mode, the login only works with the Facebook accounts registered as application roles (administrators, developers or testers). This is enough to export photos to your own account: no App Review by Facebook is required.

.. note::

    The credentials are stored locally on your computer, and are shared with all your digiKam installations using the same configuration.

Login to your Account
---------------------

Before the first login, you must set your own Facebook application credentials as described in the previous section. When you access the tool for the first time, digiKam launches your default web browser so you can log into Facebook. The tool waits for the login result on the local loopback network address of your computer, and the browser page can be closed as soon as the login is completed.

After a successful login, the tool displays your Facebook account name at the top of the dialog and the list of your online albums. The **Change Account** button can be used to disconnect and log with another Facebook account.

.. note::

    Facebook does not provide renewable tokens for this kind of application: the login is valid for about 60 days. After this delay, the tool asks you to log into Facebook again.

Using the Export Tool
---------------------

The tool proposes to export the currently selected items from the icon-view. The **+** Photos button can be used to append more items to the list.

With the **Album** options, you can select the online album to store the files to upload. You can create a **New Album** with a **Title**, a **Description**, a **Location** and a **Privacy** setting, or **Reload** the list in the combo-box if the online contents have changed in the Facebook web interface.

The photo caption sent to Facebook is built from the image **Title** and **Comment** properties of your collection items.

If the **Resize photos before uploading** option is selected, the photos will be resized before transferring to Facebook. The values will be read from the **JPEG quality** and **Maximum Dimension** settings, which can be used to adjust the maximum height and the compression. The width calculation will be done so as to maintain the aspect ratio.

Press the **Start Upload** button to transfer the items. You can click on the **Close** button to abort the uploading of the photos.

Finally, you can view the uploaded photos by visiting the Facebook website.
