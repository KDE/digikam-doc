.. meta::
   :description: digiKam Right Sidebar Maps View
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, maps, geolocation

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _maps_view:

:ref:`Maps View <right_sidebar>`
================================

.. |zoom_in| image:: images/right_sidebar_icon_zoom_in.webp
    :height: 20px

.. |zoom_out| image:: images/right_sidebar_icon_zoom_out.webp
    :height: 20px

.. |lock_map| image:: images/right_sidebar_icon_lock_map.webp
    :height: 20px

.. |copy| image:: images/right_sidebar_icon_copy.webp
    :height: 20px

There are four tools involving geolocation in digiKam and two in Showfoto:

    - The **Map Mode** of the Image Area displays the locations of geo-coded images (images with GPS data) on a map depending on the selection in the Left Sidebar, e.g. the images in the album you selected in the Album View, the images with a specified tag (selected in the Tag View), images with a specified label, and so on. This tool is only available in digiKam.

    - The :ref:`Maps <mapsearch_view>` tab on the Left Sidebar is the search tool for selecting images based on their GPS data. This is also only available in digiKam.

    - The :ref:`Geolocation Editor <geoeditor_overview>`, accessible via :menuselection:`Item --> Edit Geolocation...` :kbd:`Ctrl+Shift+G` (Linux), :kbd:`Ctrl+Shift+G` (Windows), :kbd:`⌘⇧G` (macOS) (:menuselection:`File --> Edit Geolocation...` in Showfoto), is the tool to set and to edit GPS data.

    - The **Map** tab on the Right Sidebar, described in this section, shows a map with a marker or a thumbnail to indicate the GPS location of the selected image. The map display is purely informative. The GPS coordinates are displayed below the map, along with the time the image was taken, when a single image is selected.

.. figure:: images/right_sidebar_metadatagps.webp
    :alt:
    :align: center

    The Map View From Right Sidebar

The map is navigated in the same manner as described in :ref:`Map Search section <mapsearch_view>`. Clicking on the navigation control's arrow buttons moves the map frame north/south or east/west. You can also move the map frame by using the keyboard arrow keys, or by clicking and dragging on the map. The available map backends and map styles, and their different maximum zoom levels, are described in the :ref:`Geolocation Map <geoeditor_map>` section: if the map cannot be zoomed in any further, switch the map style, for example to OpenStreetMap, with the **Map Settings** button at the left end of the row of buttons under the map.

Zoom in and out by moving the navigation control's vertical slider up and down, by clicking on the navigation control's + and - buttons, by using the Zoom in |zoom_in| and Zoom out |zoom_out| buttons just below the map, by scrolling the mouse wheel, or by using the :kbd:`+` and :kbd:`-` keys on the keyboard.

The map can be rotated from its center by click and dragging on the map while holding down the right mouse button.

The meaning of “GPS”, as well as the detailed descriptions of the functions and buttons that apply to all three geolocation maps, are described in the :ref:`Geolocation Editor <geolocation_editor>` chapter of this manual. This applies to the context menu on the map and the line of buttons under the map except the last one.

The lock icon |lock_map| will freeze the map. While the map is unlocked, it automatically recenters on the GPS position of the images when the selection changes. Once locked, the map will no longer automatically be moved when a photo is selected, and so may not be focused on the GPS points of the selected images.

The copy icon |copy|, on the next line, copies the GPS coordinates of the current image to the clipboard as plain text, as decimal latitude and longitude separated by a comma, for example ``48.858370, 2.294481``.

The coordinates below the map and the copy icon are only available when a single image with GPS data is selected (for a grouped image, the coordinates of the group leader are used). When several images are selected, no coordinates are displayed and the copy icon is disabled.

Different map services can be selected from the drop-down field under the line of buttons. Choose a map service and then click the **See more information on the Internet** button to the right.

The displayed positioning data are stored in the image's Exif tags if the option :menuselection:`Settings --> Configure digikam... --> Metadata page --> Behavior tab --> Geolocation information` is activated. That allows the location to be read by any other application that can understand Exif GPS data.
