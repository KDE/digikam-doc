.. meta::
   :description: digiKam Right Sidebar Metadata View
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, sidebar, metadata, exif, iptc, xmp, makernotes, exiftool

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _metadata_view:

:ref:`Metadata View <right_sidebar>`
====================================

.. |tags_filter| image:: images/right_sidebar_icon_tags_filter.webp
    :height: 20

.. |tools| image:: images/right_sidebar_icon_tools.webp
    :height: 20

.. contents::

All information and properties related to the images or files stored by digiKam are referred to as metadata. Metadata fields include file properties such as file size and creation date, the camera settings when the image was taken, author info, copyrights, keywords, captions, and the coordinates of the location where the image was taken.

The metadata sidebar is composed of five sub tabs **Exif**, **Makernote**, **IPTC**, **XMP**, and **ExifTool**. While the metadata sidebar is primarily designed to display information, digiKam has multiple tools for setting and editing metadata:

    - With the :ref:`Camera interface <camera_import>`.

    - The :ref:`Metadata Editor <metadata_editor>`.

    - The :ref:`Geolocation tool <geoeditor_overview>`.

    - Copying :ref:`database information to files metadata <maintenance_metadata>`.

    - Copying :ref:`file's metadata to the database <maintenance_database>`.

    - Copy and paste file metadata directly between images (:ref:`Copy and Paste Metadata <copy_paste_metadata>`).

.. figure:: images/right_sidebar_metadataexif.webp
    :alt:
    :width: 270px
    :align: center

    The Metadata View From Right Sidebar Displaying Exif Information

For each section of the metadata sidebar, a bar is available on the top of the view containing:

- A left button |tags_filter| that pops up a menu to filter the metadata list to only display some metadata fields:

  - **No Filter**: displays all metadata fields.
  - **Photograph**: displays only the most important metadata fields for photographs.
  - **Custom**: displays a customized selection of metadata fields.
  - **Settings**: selects the specific metadata fields to display in a custom display.

- A live search box in the middle of the bar. As you type in a keyword, the metadata list will be successively filtered. This is a quick way of accessing specific information.

- A right button |tools| that pops up a menu to export contents:

  - **Copy to clipboard**: copies the metadata text to the clipboard, so it can be pasted into another application.
  - **Save to file**: saves the metadata text to a data file.
  - **Print data**: exports the metadata text to a printer or PDF file.

.. note::

    The metadata view preserves the filter settings while the file selection is changed. This allows you to quickly identify differences in the metadata contents of various items by stepping through files.

.. _exif_tags:

Exif Tags
---------

Exif, which stands for `Exchangeable image file format <https://en.wikipedia.org/wiki/Exif>`_, is a file format designed specifically for digital cameras that encodes a large amount of information into each and every photograph. This information describes the camera which took the image along with the settings (including date and time) in use when the image was taken. Exif can also include an in-line thumbnail.

You can review embedded Exif information for the selected image from the first sidebar tab. The metadata fields in the Exif display are organized into one or more sections:

- **Embedded Thumbnail**: contains information about the embedded thumbnail image.

- **Global Positioning System**: contains location information if the photograph has been geo-coded.

- **Image Information**: contains general information about the image.

- **Interoperability**: contains information to support interoperability between different Exif implementations.

- **Photograph Information**: contains extended information about the photograph.

The Exif Viewer is purely informational – it cannot be used to change any of the Exif data. Scroll bars are enabled if there are more entries than available space.

.. _markernotes_tags:

Makernote Tags
--------------

The Exif standard defines a Makernote tag, which allows camera manufacturers to store custom metadata fields in the file. This is used by many camera manufacturers to store a myriad of camera settings not listed in the Exif standard, such as shooting modes, post-processing settings, serial number, focusing modes, etc. But the specifications of these custom fields is often proprietary and manufacturer specific.

You can review manufacturer-specific metadata for the selected image in the Makernote sidebar tab. The Makernote Viewer is purely informational – it cannot be used to change any of the Makernote data.

.. figure:: images/right_sidebar_metadatamakernotes.webp
    :alt:
    :width: 270px
    :align: center

    The Metadata View from the Right Sidebar Displaying Markernote Information

.. _iptc_tags:

IPTC Tags
---------

The `International Press Telecommunications Council <https://www.iptc.org>`_, is a consortium of the world's major news agencies and news industry vendors. It develops and maintains technical standards for improved news exchange that are used by virtually every major news organization in the world.

The IPTC was established in 1965 by a group of news organizations to safeguard the telecommunications interests of the world's press. Since the late 1970s IPTC's activities have primarily focused on developing and publishing industry standards for the interchange of news data.

In particular, the IPTC defined a set of metadata attributes that can be applied to images. These were defined originally in 1979, and revised significantly in 1991 to be the *Information Interchange Model* (IIM), but the concept really advanced in 1994 when Adobe defined a specification for actually embedding the metadata into digital image files - known as *IPTC headers*.

You can review embedded IPTC information for the selected image in the IPTC sidebar tab. The IPTC Viewer is purely informational – it cannot be used to change any of the IPTC data.

.. figure:: images/right_sidebar_metadataiptc.webp
    :alt:
    :width: 270px
    :align: center

    The Metadata View from the Right Sidebar Displaying IPTC Information

.. _xmp_tags:

XMP Tags
--------

The `Extensible Metadata Platform <https://en.wikipedia.org/wiki/Extensible_Metadata_Platform>`_ (XMP) is an ISO standard, originally created by Adobe Systems Inc., for the creation, processing and interchange of standardized and custom metadata for digital documents and data sets.

XMP standardizes a data model, a serialization format and core properties for the definition and processing of extensible metadata. It also provides guidelines for embedding XMP information into popular image, video and document file formats, without breaking the ability of applications that do not support XMP to read the files.

Although metadata can alternatively be stored in a sidecar file, embedding metadata avoids problems that occur when the metadata is stored separately and separated from the original image file.

XMP offers an enriched alternative method of storing IPTC fields.

You can review embedded XMP information for the selected image in the XMP sidebar tab. The XMP Viewer is purely informational – it cannot be used to change any of the XMP data.

.. figure:: images/right_sidebar_metadataxmp.webp
    :alt:
    :width: 270px
    :align: center

    The Metadata View from the Right Sidebar Displaying XMP Information

.. _exiftool_view:

ExifTool View
-------------

`ExifTool <https://en.wikipedia.org/wiki/ExifTool>`_ is a free and open-source program for reading, writing, and manipulating image, audio, video, and PDF metadata. It is a platform independent, command-line Perl application. Prior versions of digiKam used the Exiv2 library to read and write metadata, but digiKam can now use the ExifTool as an alternative that supports a wider variety of file types and metadata fields than Exiv2.

ExifTool supports many types of metadata including Exif, IPTC, XMP, JFIF, GeoTIFF, ICC Profile, Photoshop IRB, FlashPix, AFCP and ID3, as well as the manufacturer-specific metadata formats for many digital cameras.

You can review information decoded by ExifTool for the selected image in the ExifTool sidebar tab. The ExifTool Viewer is purely informational – it cannot be used to change any of the file's metadata.

.. figure:: images/right_sidebar_metadataexiftool.webp
    :alt:
    :width: 270px
    :align: center

    The Metadata View from the Right Sidebar Displaying ExifTool Information


.. _copy_paste_metadata:

Copy and Paste Metadata
-----------------------

digiKam allows you to copy embedded file metadata (EXIF, IPTC, and XMP) from one image and selectively paste it onto one or more target images, or across an entire album. This feature complements the :ref:`item properties clipboard <copy_paste_properties>` by operating directly on the file metadata layer via the powerful MetaEngine/DMetadata backend.

Ways to Copy and Paste Metadata:

1. **Context Menu:** Right-click on an image in the thumbnail Icon-View or Preview mode and choose :menuselection:`Advanced Copy/Paste --> Copy Metadata`. Then select one or more target images, right-click, and choose :menuselection:`Advanced Copy/Paste --> Paste Metadata...`.
2. **Main Menu:** The actions are also available from the main application menu under :menuselection:`Edit --> Copy Metadata` and :menuselection:`Edit --> Paste Metadata...`.
3. **Pasting to External Editors as Plain Text:** In addition to internal metadata transfer, triggering :menuselection:`Copy Metadata` automatically populates the operating system clipboard with a human-readable plain-text summary of all discoverable metadata tags (`tagKey: value`). You can paste this text directly into external applications such as Kate, text editors, email clients, or command-line scripts without needing a separate action.
4. **Drag and Drop to Items:** In the thumbnail Icon-View, click and drag a source image onto a target image (or over multiple selected target images). From the pop-up menu that appears upon drop, choose :menuselection:`Assign Metadata Here...` to open the selective paste dialog.
5. **Drag and Drop to Album:** Drag a source image and drop it onto an album folder in the left sidebar album tree view. From the pop-up menu, select :menuselection:`Assign Metadata to Album...`. digiKam opens the metadata paste dialog and applies the selected tags across all items contained in the target album.

The Whitelist Principle
~~~~~~~~~~~~~~~~~~~~~~~

To prevent metadata corruption and ensure data integrity, digiKam enforces a strict **whitelist principle**:

* **Allowed (Descriptive & Attribution Tags):** Only descriptive, attribution, and rights metadata can be copied between items:
  - **Content & Captions:** Titles, descriptions, captions, headlines, user comments, and special instructions.
  - **Attribution & Rights:** Authors, photographers, byline, credit, copyright notices, usage terms, and creator contact information.
  - **Keywords & Subjects:** Localized tags, keywords (IPTC / XMP Bag), and subject codes.
  - **Location & Geolocation:** Country, state/province, city, sublocation, intellectual genre, and GPS coordinates (latitude, longitude, altitude).
  - **Creation Timestamps:** Original capture and digitization dates (:code:`Exif.Photo.DateTimeOriginal`, :code:`Xmp.photoshop.DateCreated`).
* **Excluded (Capture Conditions & File Properties):** Hardware exposure settings (shutter speed, aperture, ISO, focal length, flash, metering mode, white balance), camera make and model, image dimensions/orientation, file modification dates (:code:`Exif.Image.DateTime`), camera manufacturer makernotes (Canon, Nikon, Sony, etc.), and agency transmission envelopes are strictly forbidden, as copying them would record false physical properties about the target image.

Selective Paste Metadata Dialog
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

.. figure:: images/right_sidebar_paste_metadata.webp
    :alt:
    :align: center

    The Selective Paste Metadata Dialog

When pasting metadata, digiKam displays the **Paste Metadata** dialog containing all whitelisted tags discovered in the source image:

* **Tag Selection:** Each tag is displayed with its standard Exiv2 key name (e.g. :code:`Exif.Image.Artist`, :code:`Xmp.dc.title`), data type, and preview value. You can selectively check only the specific tags you wish to transfer.
* **Selection Controls:** Use :guilabel:`Select All`, :guilabel:`Select None`, or :guilabel:`Invert Selection` to quickly adjust your tag selection.
* **Search Bar:** Quickly filter the displayed tags by key name or description.
* **Help:** Opens the digiKam online handbook directly to this documentation section.

Merge Semantics and Multi-Container Synchronization
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

The paste operation employs non-destructive **selective merge** semantics:

* **Selective Merge:** Only the tags explicitly checked in the dialog are updated on target files. Unselected tags, preexisting camera hardware tags, and untouched containers on the target files remain completely preserved.
* **Multi-Container Coherence:** Where standard fields exist across multiple containers (such as capture date across EXIF, IPTC, and XMP, or localized titles and comments with language qualifiers), digiKam's high-level synchronization helpers update all corresponding representations synchronously to ensure format coherence.
* **Format Capability Filtering:** Target files are evaluated before writing. If a target file format does not support a specific metadata container (for example, formats without IPTC support), unsupported tags are safely skipped without failing the rest of the batch. Audio and video files are excluded from image metadata pasting.
* **Sidecar and Storage Behavior:** Changes are written honoring your digiKam :ref:`Metadata Settings <metadata_settings>`:
  - If XMP sidecar writing is enabled, changes are automatically written to companion :file:`.xmp` sidecars.
  - If embedded metadata writing is enabled, tags are persisted directly into the image files.
  - Lazy synchronization queues file writes according to the active configuration.
* **Database & Map View Refresh:** When GPS geolocation tags are pasted, digiKam immediately updates the target item's position in the database. The Map View and right sidebar metadata panels automatically refresh to display the newly assigned geographic coordinates.

Multi-Item Selection Behaviors
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

digiKam handles metadata copying and pasting predictably across single and multiple selections:

* **One-to-Many (1 -> N):**
  When you copy metadata from a single source image and select multiple target images before choosing :menuselection:`Paste Metadata...`, the selective dialog appears once for the entire batch. Once you confirm your tag selection, digiKam iteratively applies the chosen metadata across all target files in a background worker thread. A progress dialog (:guilabel:`FileActionProgress`) reports the ongoing transfer, ensuring the user interface remains fully responsive. Target file format capabilities and sidecar settings are evaluated individually for each destination item.

* **Many-to-One (N -> 1):**
  The metadata clipboard is designed as a single-source operation to prevent contradictory or conflicting metadata payloads. If multiple source images are selected when triggering :menuselection:`Copy Metadata`, digiKam takes the currently focused item (or the first selected item in the list) as the authoritative source of metadata, and logs an informational notice in the application console. When you subsequently paste onto a single target image, that source item's metadata tags are transferred.

* **Many-to-Many (N -> N):**
  When multiple images are selected during copy and multiple images are selected during paste, the clipboard takes the first/current item from the source selection as the single payload and applies it in batch across all selected target items, showing the progress dialog.
