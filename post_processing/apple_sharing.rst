.. meta::
   :description: Share digiKam items with Apple devices using AirDrop and AirPlay
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, macos, apple, airdrop, airplay, sharing, video, images, slideshow

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _apple_sharing:

:ref:`Share with Apple Devices <post_processing>`
=================================================

The **Share with Apple Devices** tool sends local files to nearby Apple devices with **AirDrop**, or plays videos and image slideshows on a compatible device with **AirPlay**. It uses the native macOS sharing and playback frameworks.

.. note::

    This tool is available only in digiKam builds for **macOS**. It is not available on Linux or Windows.

To open the tool, select items in the icon-view and use the :menuselection:`Tools --> Share with Apple Devices...` menu entry. You can also start it from the **Tools** tab of the **Right Sidebar**. The dialog opens on the last tab used in a previous session, or on **AirDrop** the first time.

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

The **AirDrop** tab accepts local files and sends the originals without resizing, converting, or modifying them. Review the list and press **Send with AirDrop**. The native macOS sharing panel then opens, where you can choose one of the nearby Apple devices proposed by the system and confirm the transfer.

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

The **AirPlay** tab lists local video files and still images recognized by digiKam, including RAW files. Images and videos can be mixed in the same playlist and are queued in their list order. Review the list and press **Open AirPlay Player** to prepare the items.

Videos are checked with **AVFoundation**. Only playable assets compatible with **AirPlay Video** are queued. Images are rendered from digiKam previews into temporary **H.264 1920 x 1080 at 30 fps** video segments. Their aspect ratio is preserved with black letterboxing. RAW files try the embedded JPEG preview first, then the standard digiKam preview loader with its half-size RAW fallback.

The original files are not modified. Temporary image segments are removed when the native player closes.

Preparation and Playback
------------------------

Preparing images can take some time. The dialog remains open and displays a progress bar, the number of processed items, and the current file name. Only one AirPlay preparation can run at a time.

Press **Abort** to request cancellation. The dialog closes after the native operation has stopped. If preparation fails, the controls are re-enabled so that another attempt can be started.

When preparation succeeds, the native player opens paused. Click the **AirPlay** button in its destination bar to choose a compatible device. If automatic playback is disabled or no external route is active, press **Play** manually.

Native Player Settings
----------------------

The **Native Player** group provides the following settings:

.. figure:: images/apple_airplay_dialog.webp
    :alt:
    :align: center

    The Apple AirPlay Stream Player Dialog

* **Start playback automatically on an active AirPlay route**: starts playback after route selection only when external playback is active.

* **Window size**: selects the player window size: **960 x 540**, **1280 x 720**, or **1920 x 1080**.

* **Image duration**: sets the display duration of each still image, from **1 to 60 seconds**. The default is **5 seconds**.

The last used tab, the automatic playback option, the window size, and the image duration are saved and restored the next time the dialog opens.

Limitations
-----------

* Image segments use simple cuts. Transitions and animated image sequences are not implemented.

* Videos must be playable and compatible with **AirPlay Video**. Unsupported or unreadable items are skipped and logged. If no listed item can be prepared, the operation reports an error instead of opening an empty player.

* Image preparation requires temporary disk space and can take longer for large playlists or long image durations.

* Availability and playback on the destination depend on the macOS version and the AirPlay receiver.
