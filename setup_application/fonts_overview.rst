.. meta::
   :description: digiKam Fonts Settings Overview
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, setup, configure, fonts, text size

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _fonts_overview:

:ref:`Fonts Settings Overview <setup_application>`
==================================================

digiKam does not provide a single page to customize all the fonts used in the application: the font settings are placed next to the features that use them, either in the configuration dialog reachable with :menuselection:`Settings --> Configure digiKam...`, or in the settings dialogs of the tools using fonts. This section lists all these settings so that you can find them quickly.

.. note::

    The text size and the thumbnail size are two different settings. The slider at the bottom right of the main window only changes the thumbnail size. To change the text size, use the font settings below.

**The font selection modes**

Most font selectors offer two modes:

- **System Font**: digiKam follows the desktop font settings. The desktop font is re-resolved at each application start, so changes made in the desktop settings are taken into account at the next start of digiKam. No font is stored in the configuration file in this mode, and the application does not override the desktop font choice.
- **Custom Font**: you select a specific font and size with the *Choose...* button. The font is stored in the configuration file and used as is, whatever the desktop font settings.

With older digiKam versions, a stored font different from the current desktop font is considered as a custom font selection, and a stored font identical to the desktop font switches to the System Font mode.

.. note::

    On Linux, the desktop font settings are available in the system settings of your desktop environment (KDE Plasma: Appearance/Fonts). With another desktop than KDE Plasma (GNOME, XFCE, ...), digiKam follows the desktop font settings only if the Qt platform theme integration for this desktop is loaded, which is generally the case with the distribution packages but not with the AppImage bundle. On Windows and macOS, there is no desktop font setting for applications: use the **Application font** setting described below to select a custom font for the whole application, or rely on the display scaling factor to enlarge the whole interface.

**Where are the font settings?**

.. list-table::
   :widths: 35 65
   :header-rows: 1

   * - What to change
     - Where
   * - Text everywhere in the application (menus, dialogs, sidebars)
     - :menuselection:`Settings --> Configure digiKam... --> Miscellaneous page --> Appearance` section: **Application font**, see :ref:`Appearance Settings <appearance_settings>`.
   * - Text under the thumbnails in the icon view
     - :menuselection:`Settings --> Configure digiKam... --> Views page --> Icons tab`: **Icon View font**, see :ref:`Icon View font <iconview_font>`.
   * - Text in the tree-views of the left and right sidebars (Albums, Tags, Dates, Searches, Labels, People, ...)
     - :menuselection:`Settings --> Configure digiKam... --> Views page --> Tree-Views tab`: **Tree View font**, see :ref:`Tree View font <treeview_font>`.
   * - Text overlay over the image preview (file name, captions, tags)
     - :menuselection:`Settings --> Configure digiKam... --> Views page --> Preview tab`: the OSD text font, see :ref:`Preview Settings <preview_settings>`.
   * - Text in the tooltips
     - :menuselection:`Settings --> Configure digiKam... --> Tool-Tip page`: **Tool-Tips Font**, see :ref:`Tooltip Font <tooltip_font>`.
   * - Text under the thumbnails in the camera import view
     - :menuselection:`Settings --> Configure digiKam... --> Cameras page`: the import icon view font, see :ref:`Camera Settings <camera_settings>`.
   * - Map labels in the geolocation views
     - :menuselection:`Settings --> Configure digiKam... --> Geolocation page`: the map **Default Font** in the Map Contents view, see :ref:`Map View Settings <geolocation_mapview>`.
   * - Text overlay in the Slide Show
     - The slide show settings dialog: the OSD text font, see :ref:`Slide Show <slide_tool>`.
   * - Comments caption in the Presentation tool
     - The presentation **Caption** tab: the comments font, see :ref:`Presentation <presentation_tool>`.
   * - Text overlay in the Video Slideshow export and the MJPEG Stream tool
     - The OSD text font of the video encoding tools, see :ref:`Video Slideshow <video_slideshow>` and :ref:`MJPEG Stream <mjpeg_stream>`.

**Showfoto**

Showfoto provides its own font settings in :menuselection:`Settings --> Configure Showfoto...`: an **Application font** in the Miscellaneous page, and a **Tool-Tips font** in the Tool-Tip page, see :ref:`Showfoto Settings <showfoto_setup>`.

.. note::

    The fonts listed above are the fonts used by the application interface. Other font settings exist to render text *inside* the image contents, like the watermark batch tool, the **Insert Text** editor tool, the print caption font, or the calendar fonts: these fonts are part of the image contents and are not intended to follow the desktop font settings.
