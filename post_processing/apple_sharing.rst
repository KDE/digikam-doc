.. meta::
   :description: Share digiKam items with Apple devices using AirDrop and AirPlay
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, macos, apple, airdrop, airplay, sharing, video

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _apple_sharing:

:ref:`Share with Apple Devices <post_processing>`
=================================================

The **Share with Apple Devices** tool sends local files to nearby Apple devices with **AirDrop**, or plays videos on a compatible device with **AirPlay**. It uses the native macOS sharing and playback frameworks.

.. note::

    This tool is available only in digiKam builds for **macOS**. It is not available on Linux or Windows.

To open the tool, select items in the icon-view and use the :menuselection:`Tools --> Share with Apple Devices...` menu entry. You can also start it from the **Tools** tab of the **Right Sidebar**. The dialog opens on the last tab validated in a previous session, or on **AirDrop** the first time.

Item List
---------

Only local files are included in the dialog. The item list displays thumbnails and the following columns: **File Name**, **Album**, **Date**, **Dimensions**, **File Size**, and **Tags**.

The list controls can be used to add items, remove selected items, change their order, or clear the list. All items remaining in the active list are included in the operation; the highlighted rows are used by the list controls, not as a filter for sharing.

AirDrop
-------

.. figure:: images/apple_sharing_airdrop.webp
    :alt:
    :align: center

    The Apple Sharing AirDrop View

The **AirDrop** tab sends the original files without resizing, converting, or modifying them. Review the list and press **Send with AirDrop**. The native macOS sharing panel then opens, where you can choose one of the nearby Apple devices proposed by the system and confirm the transfer.

.. figure:: images/apple_airdrop_dialog.webp
    :alt:
    :align: center

    The Apple AirDrop Selection Device Dialog

AirPlay
-------

.. figure:: images/apple_sharing_airplay.webp
    :alt:
    :align: center

    The Apple Sharing AirPlay View

The **AirPlay** tab is used to play videos on a compatible device. Press **Play with AirPlay** to open the native player, then use its AirPlay route picker to choose the destination.

The **AirPlay** tab lists the video files from the selection. When playback starts, macOS checks each asset with **AVFoundation** and queues only videos compatible with **AirPlay Video**. If none of the listed files is compatible, the operation reports an error instead of opening an empty player.

The **Native Player** group provides the following settings:

.. figure:: images/apple_airplay_dialog.webp
    :alt:
    :align: center

    The Apple AirPlay Stream Player Dialog

* **Start playback automatically**: starts playback as soon as the player opens.

* **Window size**: selects the player window size: **960 x 540**, **1280 x 720**, or **1920 x 1080**.

The last validated tab, the automatic playback option, and the window size are saved and restored the next time the dialog opens.

Limitations
-----------

.. important::

    Photo slideshow generation is not implemented. The **AirPlay** tab is exclusively for video playback; it does not create a slideshow from photos.
