.. meta::
   :description: Using digiKam Presentation Tool
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, slide, presentation, GPU, Qt Quick, effects, Plasma, wallpaper, GPS, map, title, rating, labels

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _presentation_tool:

:ref:`Presentation Tool <slideshow_tools>`
==========================================

The **Presentation** tool creates a configurable full-screen slide-show of your images using advanced visual effects. The Presentation and GPU Image Viewer tools are implemented with **Qt Quick**. They use the graphics backend provided by the platform instead of requiring OpenGL specifically.

With this tool you can create a perfect slide show with just three mouse clicks. When opening the tool from the :menuselection:`View --> Presentation` menu, the Presentation window **Main** page will appear asking questions as to how you want to stage your slide show. You can choose between the selected images or all images in the same album.

.. figure:: images/presentation_main.webp
    :alt:
    :align: center

    The Presentation Tool Dialog

The **Use GPU transitions** checkbox enables smooth image transitions and the **Ken Burns** effect using Qt Quick rendering. When it is disabled, the standard transition effects are used instead.

The **Print filename** checkbox enables displaying the item filename in the lower left corner. **Print title** displays the item title above the caption, and **Print captions** displays the description string of the item. **Progress Indicator** displays the pending item to slide with the tool. These on-screen text labels can be selected with the mouse. Selecting a label pauses the slide-show. Use :kbd:`Ctrl+C` on Linux and Windows, or :kbd:`⌘C` on macOS, to copy the selected text.

The **Show labels editor** option displays the color label and pick label editors for the current item. **Show rating editor** displays its rating editor. Using one of these editors pauses the slide-show and applies the change to the current item. Use the play button to resume the presentation.

The **Show geolocation map** option displays a small, read-only map centered on the GPS position of the current item. **Map backend** selects **Local map (Marble)** or the online **Web service (Google Maps)**. If the item has no GPS coordinates, the overlay displays **No GPS position available for this item**. This option is only available in builds with geolocation support.

The content overlay options, including title, labels, rating, and map, are disabled when the **Ken Burns** effect is selected.

The **Use background color for images** button allows you to customize the color used as background while displaying items. This can be useful for images using transparency.

The **Loop** checkbox will enable running the whole show in an endless loop (until manually stopped with :kbd:`Esc`).

The **Shuffle Images** checkbox will enable displaying the images randomly (not using the current images collection order).

The **Delay Between Images** is expressed in seconds by default. Enable **Use milliseconds instead of seconds** in the **Advanced** tab to set it in millisecond steps. 1500 milliseconds corresponds to 1.5 seconds. The best timing also depends a bit on your computer power and the transition effect. Try it out before you show it to your friends!

The **Effect** list contains the transitions available for the selected rendering mode. The **Random** selection will change the transition effect with every image.

The **Caption** tab allows you to customize the font properties to render item descriptions over the screen.

.. figure:: images/presentation_caption.webp
    :alt:
    :align: center

    The Caption Settings from Presentation Tool

The **Soundtrack** tab allows you to append audio tracks to play during the slideshow.

.. figure:: images/presentation_soundtrack.webp
    :alt:
    :align: center

    The Soundtrack Settings from Presentation Tool

The **Advanced** tab allows you to customize special slideshow settings to use in particular conditions. Its **GPU effects** group provides the **Use full screen resolution (slower)** option for GPU transitions. The **Ken Burns effect** group controls fade-in/fade-out, cross-fade, and whether visual effects use the same speed.

.. figure:: images/presentation_advanced.webp
    :alt:
    :align: center

    The Advanced Settings from Presentation Tool

During the slide-show, you can access a toolbar on the upper left screen corner. Move the mouse cursor to the top left of the screen to access it.

With this tool bar, you can drive the progress of the slide show. You can pause or play the slide-show, go back to the preview image, go to the next image, and stop the slide-show.

In the lower left screen corner you can see the current image file name, the current image index, and the total number of images included in the slide-show.

.. figure:: videos/presentation_view.webp
    :width: 600px
    :alt:
    :align: center

    Screencast of the Presentation Tool Running with Cube GPU Effect and Showing OSD on the Top of Screen

Plasma Wallpaper integration
----------------------------

On Linux with KDE Plasma, when support is enabled in the digiKam build, the Presentation plugin provides the **Export for Plasma Wallpaper...** action. It exports the selected items, or the current album when there is no selection, as numbered JPEG previews in a new or empty folder. The export dialog lets you choose the destination and the preview settings.

Open :menuselection:`System Settings --> Wallpaper` in Plasma, select **digiKam**, and set **Preview folder** to the exported folder. The Presentation plugin is also available as a **KCM extension** in the Plasma Wallpaper configuration, including the lock-screen wallpaper settings. The configuration page provides **Delay between images**, **Order** with **Sequential** or **Random**, **Transition (digiKam)**, **Ken Burns effect (digiKam)**, and **Image sizing**.

The wallpaper module reuses the digiKam transition and Ken Burns managers. It reads only the exported JPEG previews, not the digiKam database or the original files. Only these exported previews can be visible on the desktop and the lock screen. Use a dedicated export folder and review the privacy warning before enabling the wallpaper on the lock screen.

This integration is optional and depends on the digiKam package. Plasma wallpaper support can be disabled in bundled builds.
