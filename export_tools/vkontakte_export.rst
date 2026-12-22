.. meta::
   :description: digiKam Export to VKontakte Web-Service
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, vkontakte, vk, export

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _vkontakte_export:

:ref:`Export To VKontakte <export_tools>`
=========================================

.. contents::

Overview
--------

This tool allows the user to upload photos to the `VKontakte <https://vk.com/>`_ social network, also known as VK.

VKontakte is the largest social network of the Russian-speaking internet. Users can store their images in online photo albums and share them with their friends or with everyone. The tool can be used to upload a selection of images from your collections to a VKontakte photo album using the Internet.

Use the :menuselection:`Export --> Export to VKontakte` menu entry to access this tool.

.. warning::

    VKontakte recompresses the uploaded images and changes or removes image metadata. The tool is only suitable for showing images on the web, not as a backup solution.

Login to your Account
---------------------

When accessing the tool for the first time, the **Change Account** button in the **Account** panel starts the authentication process. An embedded web browser dialog pops up and loads the VKontakte authentication page: enter your VKontakte credentials and grant the requested permissions to the digiKam application. You can close the dialog as soon as the login is completed.

.. note::

    digiKam uses the VKontakte application programming interface for standalone applications. The application identifier bundled with digiKam is being renewed with VKontakte: if the login fails with an application error, use your own application identifier created on the VKontakte developers platform (a standalone application with the Photos permission), by setting the VkAppId key in the VKontakte Settings group of the digiKam configuration file.

After a successful login, the tool displays your name at the top of the dialog, and the **Change Account** button can be used to disconnect and log with another VKontakte account.

Using the Export Tool
---------------------

The tool proposes to export the currently selected items from the icon-view. The **+** Photos button can be used to append more items to the list.

With the **Album** options, you can select the online album to store the files to upload. You can **Reload** the list of albums, or create a **New Album**. The new album dialog provides a **Title**, a **Summary**, and the **Privacy Settings**: the album and the comments can be available to **Only me**, to **My friends**, to **Friends of my friends**, or to **Everyone**. An existing album can be **Edited** or **Deleted** from the same panel. If no album is selected, the tool asks you to select one before uploading.

Press the **Start Upload** button to transfer the items. The progress bar displays the current operation and the errors reported by the service. You can click on the **Close** button to abort the uploading of the photos.

.. note::

    The **Save in high resolution** option is not taken into account yet: the photos are uploaded in the standard resolution of the service. The option will be connected in a future release.

Finally, you can view the uploaded photos by visiting the VKontakte website, or by clicking the link displayed in the **Account** panel, which opens your online albums page.
