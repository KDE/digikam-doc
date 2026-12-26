.. meta::
   :description: The digiKam Video Editor
   :keywords: digiKam, documentation, user manual, photo management, open source, free, help, learn, easy, video, editor, trim, rotate, transcode, adjust

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _video_editor:

:ref:`Video Editor <post_processing>`
=====================================

The Video Editor tool available from :menuselection:`Tools --> Edit Video...` allows to apply basic editing operations to a video file, in the same spirit than the video editing tools available on smartphones: trim a time range, rotate, adjust the colors and the exposure, and convert the file to a modern format.

The tool processes a single file at a time: select a video item in your collection and start the tool. The original file is never modified: the result is always written to a new file, so you can safely experiment.

.. note::

    The Video Editor tool relies on the FFmpeg libraries in the background to process media. The available video encoders depend on the FFmpeg version installed on your computer; if an encoder is not available, the tool will tell you when you start the processing.

The dialog is organized in two views separated by a movable splitter:

- On the left, the media view: the frame previews at the selection bounds, the player, the timeline with the filmstrip of the media, and the trim selection buttons.
- On the right, the settings in four tabs: **Metadata**, **Orientation**, **Adjustments**, and **Output**.

.. figure:: images/video_editor_dialog.webp
    :alt: The Video Editor dialog with a vertical video loaded
    :align: center

The **Metadata** tab lists the properties of the source media: the file name, the container, the video and audio codecs, the dimensions, the duration, and the orientation, with the portrait or landscape hint. This is the first tab: it helps you to know the context of the media quickly, and to be sure that you edit the right file.

.. figure:: images/video_editor_metadata.webp
    :alt: The Metadata tab of the Video Editor
    :align: center

.. note::

    The player shortcuts are :kbd:`Space` to play or pause, :kbd:`I` to set the selection start at the play-head position, and :kbd:`O` to set the selection end.

**Trimming the Media**

Use the timeline to seek in the media and to select the time range to keep: drag the selection handles over the filmstrip, use the **Set Start** and **Set End** buttons to snap the bounds at the current play-head position, or use the :kbd:`I` and :kbd:`O` shortcuts while playing. Use the **Reset** button to restore the full media range.

.. figure:: images/video_editor_timeline.webp
    :alt: The timeline with the filmstrip and the selection handles
    :align: center

The frame previews on the left side of the player show the first and the last frames of the selection.

.. note::

    With the loss-less stream copy output format, the selection is aligned on the video key-frames: the effective range can differ a little from the requested one, and it is reported at the end of the processing. With a re-encoded output format, the selection is frame-accurate.

**The Orientation Tab**

The **Orientation** combo-box shows the orientation currently stored in the video container, and lets you rotate the media by 90, 180, or 270 degrees clockwise. Two mechanisms are used:

- With the loss-less stream copy output format, the rotation is written in the container as metadata. This is a loss-less operation, but only QuickTime based containers (MP4, MOV) support it.
- With a re-encoded output format, the rotation is baked in the video frames whatever the input container is: the result plays with the right orientation everywhere.

The **Straighten** slider allows to rotate the video by a free angle, between -45 and 45 degrees, to fix for example a crooked horizon at the sea side. Like the straighten tool of a smartphone, the video is slightly zoomed and cropped to hide the rotation corners. The angle is applied after the orientation rotation. This operation requires a re-encoded output format: it is not available with the loss-less stream copy output format. The adjustments preview can be used to tune the angle at the play-head position.

.. figure:: images/video_editor_orientation.webp
    :alt: The Orientation tab with the rotation combo-box and the Straighten slider
    :align: center

**The Adjustments Tab**

The **Adjustments** tab provides five sliders to fix the colors and the exposure of the video: **Brightness**, **Contrast**, **Gamma**, **Saturation**, and **Exposure** (in EV). The neutral value of each slider is 0. A frame preview at the current play-head position is rendered with the orientation and the adjustments applied, so you can compare with the player on the left side. The preview is refreshed when you change a value.

.. figure:: images/video_editor_adjustments.webp
    :alt: The Adjustments tab with the sliders and the frame preview
    :align: center

.. note::

    The adjustments require a re-encoded output format: they are not applied with the loss-less stream copy output format.

**The Output Tab**

The **Output** tab defines the target file:

- **Target folder**: the folder where the processed file is written. It defaults to the source video folder.
- **File name suffix**: the suffix appended to the file name to build the target file name, `_trimmed` by default.
- **Output format**: the output container and codec. **Same as original (loss-less stream copy)** copies the streams without re-encoding: this is the fastest and the best quality option, but the orientation change is limited to the metadata support of the container, and the adjustments are not available. The re-encoding formats are **MP4 - H.264 video**, **MP4 - H.265 video**, and **WebM - VP9 video**.
- **Quality**: the video quality of the re-encoded target file. **High quality** produces larger files, **Small files** produces a lower quality, and **Balanced** is a good default.
- **Resolution**: the size of the re-encoded video. **Same as original** keeps the source size, and the other entries scale the video down to the selected height (2160p, 1080p, 720p, or 480p). The aspect ratio is preserved, and a video is never scaled up: a height larger than the source one is ignored. The adjustments preview shows the re-scaled frame.
- **Keep the original file date**: copy the file date of the source video to the target file.

.. figure:: images/video_editor_output.webp
    :alt: The Output tab of the Video Editor
    :align: center

.. note::

    With a re-encoded output format, the audio stream is copied when the target container supports it, else it is re-encoded (AAC for MP4, Opus for WebM). The MP4 files are finalized for network streaming.

**Processing the Media**

Press the **Save** button to process the media. The progress bar is displayed at the bottom of the dialog during the processing, and you can cancel the operation at any time. At the end, a message reports the target file and the effective trimmed range.
