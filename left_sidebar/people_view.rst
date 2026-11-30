.. meta::
   :description: digiKam Main Window People View
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, faces, detection, recognition, management, deep-learning, people

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _people_view:

:ref:`People View <left_sidebar>`
=================================

.. contents::

If you’re not just photographing machines or stars, Face Management could be a useful feature for you (even machines might have a human operator). In digiKam, this feature involves two main tasks: **Face Detection** and **Face Recognition**.

The face management workflow helps you identify and recognize people in your photos by using deep-learning neural networks. **Face Detection** identifies faces that appear in your images, which is a necessary step before recognition. **Face Recognition** then automatically identifies people in your photos, but it requires initial training by labeling a few detected faces with the corresponding names.

.. important::

   For face management to work correctly, digiKam needs to download the deep-learning models from the web. These files can either be downloaded when digiKam is first run (see :ref:`the Quick Start section <quick_start>` for details), or the files can be downloaded by clicking on the **Download required binary data** button on the :menuselection:`Settings --> Miscellaneous --> System` page.

.. _face_detection:

Face Detection
--------------

The first step is to let digiKam locate all the photos containing faces, without yet identifying who they belong to. To begin, click on the **People** tab in the left sidebar. At the bottom, you’ll find a settings view. The settings view is divided into two tabs: **Search-in** and **Settings**. In the settings view, select the Settings tab to adjust the face detection and recognition settings.

    - **Scan new images**: Select this option for your first scan, or if you want to scan recently added images that have not been scanned before.

    - **Scan all images**: Select this option when you have changed settings. This will re-scan all images selected in the **Search in** tab, which can be time-consuming.

    - **Recognize faces only**: Select this option if you have already scanned your images and want to recognize faces in the images that have already been detected.

.. figure:: images/left_sidebar_faces_settings1.webp
    :alt:
    :align: center
    :width: 300px

    The digiKam Face Management Settings View

For normal operation, use the first option, which is set as the default. This is ideal for your initial face scan or when adding new images to your library. The second and third options should be utilized when you modify settings that impact face results. Regardless of the chosen option, the system will attempt to recognize faces.  The **Search-in** tab allows you to limit the scan to specific albums or tags. See the :ref:`Search-in <search_in_tab>` section for more information. After selecting your options, click **Scan collection for faces**. 

Depending on the scope of your selection, it may take a little while for the results to appear in the Image Area. In the Tags list on the Left Sidebar, you’ll see the **People** branch of your tag tree. To view the entire set of identified faces, ensure the topmost tag **People** is selected. You’ll also notice a new virtual tag called **Unknown**, which includes all images where faces have been detected but not yet assigned to a person. If this is your first scan, you’ll find the entire set of identified faces here as well.

.. note::

    The special tags used by the face management (**People**, **Unknown**, **Unconfirmed**, **Ignored**) are created in the database with the interface language active at the time of their creation, generally the language of the first face scan. They are regular tags, like the names you assign to people: changing the application language later does not translate them. You can rename them manually: the face management identifies them by internal properties, not by their names, so renaming is safe. As these tags can be written to the image metadata as keywords, including the tag path starting with the **People** tag, choose the language variant you want for them deliberately.

.. figure:: videos/left_sidebar_faces_detection.webp
    :width: 600px
    :alt:
    :align: center

    Screencast of digiKam Faces Detection Process Running Over Collections and Populating the Database

Note that the thumbnails presented here do not show the whole image. They show the area of the image where the face detection model added a **Face Tag**. You can see the whole image if you click on the thumbnail. In the preview that opens, you will see the whole image with all the face tags on them. If you don't see them, click the people button |icon_showfacetags| in the upper left corner of the preview. If there is more than one face tag on the image it will also be represented by more than one thumbnail.

.. |icon_showfacetags| image:: images/left_sidebar_icon_showfacetags.webp

The list of detection samples below comes from a huge collection of photos scanned by digiKam.

==== ============================================================= =============================================
 ID  Face Detected Samples                                         Comments
==== ============================================================= =============================================
 01  .. figure:: images/left_sidebar_face_detection_sample_01.webp An under-exposed face
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 02  .. figure:: images/left_sidebar_face_detection_sample_02.webp An animal face
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 03  .. figure:: images/left_sidebar_face_detection_sample_03.webp A blurry child face
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 04  .. figure:: images/left_sidebar_face_detection_sample_04.webp A non-human face
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 05  .. figure:: images/left_sidebar_face_detection_sample_05.webp A very blurry and partial face
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 06  .. figure:: images/left_sidebar_face_detection_sample_06.webp A rotated face
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 07  .. figure:: images/left_sidebar_face_detection_sample_07.webp A face covered with a hood
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 08  .. figure:: images/left_sidebar_face_detection_sample_08.webp A face in profile
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 09  .. figure:: images/left_sidebar_face_detection_sample_09.webp An under-exposed and partial face
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 10  .. figure:: images/left_sidebar_face_detection_sample_10.webp A false positive detection
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 11  .. figure:: images/left_sidebar_face_detection_sample_11.webp An animal face
        :width: 64px
        :alt:
        :align: center
---- ------------------------------------------------------------- ---------------------------------------------
 12  .. figure:: images/left_sidebar_face_detection_sample_12.webp A face covered by a raquet
        :width: 64px
        :alt:
        :align: center
==== ============================================================= =============================================

Screenshots **02** and **11** were selected to highlight an important feature: the algorithm can detect animal faces. This is not a false positive, unless you specifically want to see only human faces in your collection.

Screenshot **10** is an incorrect (false positive) result, demonstrating that the algorithm sometimes identify details in an image that resemble a face but are not actually faces. This is where the **Remove** button comes in handy. It removes the face tag from the photograph, and if it is the only face tag remaining, the photograph will disappear from the scan results.

Screenshots **01**, **03**, **05**, **08**, **09**, and **12** may be considered non-faces or can be filtered out by increasing the **detection accuracy** setting in the face management **Settings** view. However, these examples demonstrate the algorithm’s ability to detect faces even in challenging conditions.

Screenshot **04** shows the model can detect other non-human faces in images, including statues, paintings, and pictures within images.

Once the scan is finished, a new tag labeled **Unknown** should appear under People in the People view. You will need to manually tag some of these faces before digiKam can begin automatically matching other unknown faces.

.. _face_tagging:

Face Tagging
------------

Assigning names to face tags is a crucial step for Face Recognition. digiKam can only recognize faces if it has reference faces for comparison. It’s your job to train it by identifying faces, such as labeling them as Lara, Juan, Peter, etc. Usually, you only need to manually tag one face for a person for the recognition process to identify additional faces.

After performing a scan as described in the previous section, you select the **Unknown** tag on the Left Sidebar.

.. figure:: images/left_sidebar_faces_tag_assigned_iconview.webp
    :alt:
    :align: center
    :width: 600px

    The digiKam Face Management Icon-View allows for multiple selections of similar faces to be tagged with the name **Adam**.

In the field labeled **Who Is This?** you can either type in the name of an existing People tag out of your tag tree or use the drop-down function to show your tag tree and select a tag. You can also apply the same tag to multiple faces at the same time. **Confirm** saves the name to the database and moves the thumbnail from **Unknown** to the face tag.

.. figure:: images/left_sidebar_faces_tag_confirmed_iconview.webp
    :alt:
    :align: center
    :width: 600px

    The digiKam Face Management Icon-View displaying a confirmed set of 6 faces tagged with the name **Adam**.

.. note::

    Using the context menu item **Assign Tag** instead of the procedure described above will not assign a face tag. Instead, it will assign a regular tag to the entire image.

Once a face tag is confirmed, digiKam only shows the name without the buttons to remove, edit, or confirm. If you need to edit or remove a confirmed face tag, simply double-click on the name and the buttons will reappear.

For more information about automatic face tagging using digiKam's face recognition engine see :ref:`the next section <face_recognition>` of this manual.

You can manually tag people in different ways:

- From the **Unknown** tab in the **People** view: hover on any **Unknown** face from the icon-view and use the text box to assign a name. This will create a new face tag in the case of a person whose name hasn't already been entered.

    .. figure:: videos/left_sidebar_face_tagging.webp
        :alt:
        :align: center
        :width: 200px

        Screencast of Manual Face Tagging From Icon-View

- From Left Sidebar **People** tab: use drag and drop between the icon-view and the face-tags tree view. Select items labeled **Unknown** that you want to assign a face-tag. Perform a move with the mouse to the **People** items hierarchy. A pop-up menu will appear to confirm the face assignment.

    .. figure:: videos/left_sidebar_faces_drag_drop.webp
        :width: 600px
        :alt:
        :align: center

        Screencast of Manual Face Assignment Using Drag And Drop

- From keyboard shortcut: you can assign a magic key to a face-tag and quickly use the keyboard to assign the face-tag name to selected items.

    .. figure:: images/left_sidebar_face_tag_properties.webp
        :alt:
        :align: center

        The digiKam Face Tag Properties Dialog With a Keyboard Shortcut Assigned

In case there's a face you don't wish to be recognized, you can mark it as ignored. This leads to the creation of a new **Ignored** tag. This is reversible, you can later unmark the face if needed.

    .. figure:: images/left_sidebar_faces_tag_ignored_iconview.webp
        :alt:
        :align: center

        A Face Marked as **Ignored** From Icon-View

In addition to tagging auto-detected faces, you can manually add a face region:

- From **Preview Mode**: click on **Add a Face Tag** icon or select the option in the context menu, as highlighted in the screenshot below.

    .. figure:: images/left_sidebar_addfacetag.webp
        :alt:
        :align: center

        The digiKam Manual Face Tagging From Context Menu

    Then draw a rectangle around the face while holding the left mouse button followed by entering the person's name and pressing :kbd:`Enter` key. If you press :kbd:`Esc` key, this will exit the person's name editor.

    .. figure:: images/left_sidebar_face_region.webp
        :alt:
        :align: center

        The digiKam Manual Face Tagging Editor

    .. note::

        Instead of clicking on **Add A Face Tag** icon, you can draw a face region while holding :kbd:`Ctrl` (Linux), :kbd:`Ctrl` (Windows), :kbd:`⌘` (macOS) key.

    The **Preview Mode** context menu also includes two other options for manual face tagging:

        - **Scan For Faces**: This option triggers the face detection algorithm to automatically identify and mark face areas on the image. By default, these faces are labeled as **Unknown** in the database. The process uses the most recent **Face Detection** settings. If faces are detected, you can manually edit the face names as previously described.

        - **Show Face Tags**: This displays the visible face tag areas and automatically switches to edit mode when the mouse hovers over them.

    .. note::

        In the :ref:`Miscs Behavior <behavior_settings>` view of the configuration dialog, an option can be turned on to only populate the tags tree-view with the face tags assigned to a face while you enter a name.

Unusable Face Regions
~~~~~~~~~~~~~~~~~~~~~

Your photos may already contain face regions in their metadata, which digiKam reads when it scans the files. A region is unusable if it is smaller than one pixel or far too large, or if digiKam cannot read the image. Starting with **digiKam 9.3.0**, an unusable region does not create a face tag:

- If the region has a name, digiKam only assigns it to the image as a regular tag. You will find the person in the **Tags** tab of the left sidebar, but there is no face tag for them on this image in the **People** view.

- If the region has no name, it is skipped.

Older versions could save such regions as face tags, which may for example show the whole image as a thumbnail under **Unknown**. They are not removed automatically. To remove one, hover over its thumbnail in the **People** view and click the delete button in the top-right corner. Your other face tags on the image are not affected. However, if you had already ignored several of these on one image, or given them the same name, they may be removed together.

.. _face_recognition:

Face Recognition
----------------

Once you have assigned a tag to a few photographs, you can have digiKam try to match **Unknown** faces with similar faces that have already been confirmed (tagged). To start this process, go to the workflow tab, select **Recognize faces only**, and then click **Scan Collection For Faces**. The process will tag similar **detected** faces with the appropriate People tag from your tag tree, and the corresponding thumbnail will disappear from the **Unknown** tag selection. The thumbnail will appear in the **Unconfirmed** tag section and will be added to the suggested face tag section.

.. figure:: images/left_sidebar_faces_tag_recognized_iconview.webp
    :alt:
    :align: center
    :width: 600px

    The digiKam Face Management Icon-View with newly recognized faces with a suggested tag of **Adam**.

Face Recognition is faster than Face Detection but it still makes sense to use the **Search-in** tab to restrict the scan to certain albums or tags in the Albums tab, such as the **Unknown** tag, or to specific file types using the file type filter. See the :ref:`Search-in <search_in_tab>` tab.

.. figure:: images/left_sidebar_faces_tag_validate_iconview.webp
    :alt:
    :align: center
    :width: 600px

    The digiKam Face Management Icon-View with newly recognized faces suggested as **Adam**.

The results of new facial recognition appear as **Unconfirmed** results. These results will be marked with the **Unconfirmed** tag and the tag of the person suggested for each face. To complete the recognition process, you need to **Confirm** the newly recognized faces. Once confirmed, these faces will be permanently moved to the appropriate face tag. Hovering over unconfirmed faces will display several options:

    - The **Confirm** button allows you to save the suggestion. This assigns the suggested name to the face.

    - The **Reject** button moves the face back to **Unknown** if the suggestion is incorrect.

    - The **Delete** button removes the face region from the database if the suggestion is not a face.

By default, faces are categorized based on their name. You can change this behavior by going to :menuselection:`View --> Separate Items`. Using a different categorization order will result in **Confirmed** and **Unconfirmed** faces appearing mixed together. To adjust this, you can modify the sorting order within each category by going to :menuselection:`View --> Sort Items --> By Face Type`.

.. note::
    digiKam does not keep a record of rejected faces. The same face might be suggested in future recognition scans. To avoid this, you can either label the face with a new name or choose to **ignore** it.

.. _how_recognition_works:

How Recognition Works
---------------------

Face recognition in digiKam is cumulative. When more faces are confirmed to a tag name, digiKam can find more faces that are similar. When first building your library, it may take several recognition scans of your library to recognize all of the similar detected faces. This allows digiKam to learn different aspects of faces, and helps it to recognize the same person at different ages.

    * Example 1: A picture of a face from the front will match with similar faces turned slightly to the side.  Faces turned slightly to the side will match with similar faces turned mostly to the side. Faces turned mostly to the side will match with similar faces in full profile.
    * Example 2: A picture of a child will match with similar faces when the child is about the same age, and when the child is a year or two younger and older.  Faces of the child when they are a few years younger or older will match with similar faces when they are even younger or older.

.. important::
    It is recommended you run several **Recognize faces only** scans when you are first building your library. Carefully review and confirm the suggestions between each scan.

The accuracy of face recognition is very high once you have built and trained your library.

.. important::
    Carefully review face name suggestions before confirming them. A single incorrect confirmation can lead to numerous inaccurate suggestions from the face recognition system.

To improve face recognition results, in addition to adjusting the settings mentioned below, you can also improve accuracy by rebuilding the training data. This can be achieved by navigating to :menuselection:`Tools --> Maintenance --> Detect And Recognize Faces` and selecting **Rebuild all training data**.

.. _search_in_tab:

Search-in Tab
-------------

The **Search-in** tab lets you choose which albums and image tags to include in a scan. You can select specific albums or tags for detection and recognition.

- For **Scan all images** and **Scan new images** , digiKam will scan the images selected in the filter for faces.

- For **Recognize faces only**, digiKam will attempt to match **Unknown** and **Unconfirmed** face tags in the images included in the filter with all confirmed face tags.

.. figure:: images/left_sidebar_faces_settings2.webp
    :alt:
    :align: center
    :width: 300px

    The digiKam Face Management Search-in View

The **Search-in** tab also provides a file type filter. By default, the
**All file types** option is enabled and the scan processes every item found
in the selected albums and tags, which is the recommended behavior for normal
use. Uncheck this option to restrict the scan to specific file formats.

When the option is unchecked, a list of the image file types registered in
the database is displayed, each one with the number of items of that format.
Only the items whose file type is checked in the list are scanned for faces.
If you uncheck the last checked file type, the **All file types** option is
automatically selected again, so a scan is never silently reduced to nothing.

This filter is especially useful when the collection contains grouped pairs of
the same shot, for example RAW and JPEG files. Scanning both files of each pair
doubles the scan time and produces every face twice in the results. Restricting
the scan to a single file type, typically JPEG, processes each shot only once.

.. note::

    Items passed explicitly to a scan, for example a selection sent from the
    icon-view, are never filtered: an explicit selection is always scanned
    whatever its file type. The file type filter only applies to the items
    collected from the albums and tags selected in the **Search-in** tab.


.. _settings_tab:

Settings Tab
------------

The **Settings** tab lets you fine-tune the results from detection and recognition scans. Here, you can adjust the detection and recognition models, set the accuracy levels, and configure face detection for special cases. Additionally, you can control the processor load used for face detection and recognition. The default values have been carefully chosen for normal use after exhaustive testing on multiple datasets, including industry standard datasets such as `LFW <https://vis-www.cs.umass.edu/lfw/>`_, and personal datasets.

.. figure:: images/left_sidebar_faces_settings1.webp
    :alt:
    :align: center
    :width: 300px

    The digiKam Face Management Detection Settings View

Face Detection Settings
~~~~~~~~~~~~~~~~~~~~~~~

For Face Detection, there are 2 settings the user can adjust to control how digiKam determines if there is a face in an image.

- **Accuracy**: Lower accuracy settings may detect more faces in an image, but it will also increase the number of incorrect areas identified as faces (false positives). The default setting of 7 is recommended for normal use.

- **Face Size**: Larger face size settings increase the speed of face detection but may miss small faces in group photos or in the background of images. See the **Special Cases** section below for more details.

Face Recognition Settings
~~~~~~~~~~~~~~~~~~~~~~~~~

For Face Recognition, there is only one setting the user can adjust to control how digiKam matches **Unknown** faces to confirmed faces.

- **Accuracy**: Lower accuracy settings will produce more suggestions but will increase the number of incorrect suggestions. The default setting of 7 is recommended for normal use.

.. _birth_dates_settings:

Birth Dates Settings
~~~~~~~~~~~~~~~~~~~~

The **Birth Dates** section controls :ref:`age-aware face recognition <age_aware_recognition>`, which uses the birth dates entered in the :ref:`Person Details <person_birth_dates>` of each person.

- **Use Birth Dates (Age-Aware Recognition)**: the master switch for the whole feature, including the rule below about photos taken before a person's birth. It is on by default. When it is off, recognition behaves exactly as it does without birth dates.

- **Never suggest a person for photos taken before their birth**: a firm rule. One day of leeway allows for time zones and camera clocks that are set slightly wrong.

- **Only trust capture dates from metadata (ignore file dates)**: applies the firm rule only when the photo's date comes from its Exif, XMP or IPTC metadata. Scanned prints and copied files often carry the date of the scan or the copy, which could wrongly hide a correct match. Keeping this option on is recommended.

- **Prefer reference photos of the person at a similar age**: when digiKam compares a face with a person's confirmed photos, photos of that person at a similar age count a little more.

- **Age influence**: how much age can matter, from 0% to 50%, with 25% by default. At 25%, a reference photo taken at a very different age keeps at least 75% of its weight. Age only adjusts confidence; it never rules out a match on its own.

Unchecking **Prefer reference photos of the person at a similar age**, or setting **Age influence** to 0%, turns off only the age weighting. The rule about photos taken before a person's birth keeps working until you uncheck **Use Birth Dates (Age-Aware Recognition)**.

.. figure:: images/left_sidebar_faces_settings_birthdates.webp
    :alt:
    :align: center
    :width: 300px

    The digiKam Face Management Birth Dates Settings View

These settings apply to every workflow: **Scan new images**, **Scan all images** and **Recognize faces only**. A change takes effect at the next scan, without restarting digiKam.

Work on all processor cores
~~~~~~~~~~~~~~~~~~~~~~~~~~~

Face detection and face recognition can be time-consuming tasks depending on the size of your library and filtering selected in **Search-in**. It is recommended to use all processor cores.  This will make the process run faster, but it can potentially make other processes run slower and make your computer feel unresponsive while faces are being processed. You can uncheck **Work on all processor cores** if your machine is slow and you want to perform other tasks while the face scan is running.

.. tip::
   Because of technical limitations on Windows, multi-core support for MariaDB databases does not perform well. For better performance, we recommend using a SQLite database instead.

.. _age_aware_recognition:

Age-Aware Recognition
---------------------

digiKam can use the birth dates of the people in your collection, together with the capture date of each photo, to improve face suggestions. It does this in two ways:

- **A firm rule**: a person is never suggested for a photo taken before they were born.

- **A gentle preference**: confirmed photos of a person at a similar age count a little more when digiKam compares faces.

People without a birth date are handled exactly as before. To use the feature, enter birth dates in the :ref:`Person Details <person_birth_dates>` of the people concerned, then choose the options in the :ref:`Birth Dates settings <birth_dates_settings>`.

When a Birth Date Changes
~~~~~~~~~~~~~~~~~~~~~~~~~

When you save a new or changed birth date, digiKam checks the unconfirmed suggestions of that person in the background. Any suggestion on a photo taken before the new birth date goes back to **Unknown**. This usually takes a few moments, but it can take longer for a person with very many unconfirmed suggestions.

- Confirmed faces are never changed. If a confirmed face predates the birth date, either the birth date or the photo date is probably wrong, and the decision is left to you.

- Moving a birth date earlier does not restore suggestions that were removed before. Run **Recognize faces only** again to get fresh suggestions.

Example
~~~~~~~

This example uses a family collection from 2004 to 2014 with two brothers who looked alike as babies. The younger brother was born on 2009-11-09.

- **Birth dates off**: the younger brother got 234 suggestions. Many of them were on photos from 2005 to early 2009, taken before he was born, which show his older brother.

- **Birth dates on**: he got 28 suggestions, all on photos taken after his birth. The earlier photos went back to his older brother.

- **Birth date moved to 2014**: his earlier suggestions were removed, and his confirmed faces stayed untouched.

Why Some Same-Age Suggestions Remain
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Because the age preference is gentle, siblings who looked alike at the same age can still be confused. This is most likely when one child has many confirmed photos at a given age and the other has only a few. digiKam then follows the stronger set of examples, even with birth dates set.

To improve this, confirm more photos of each person at the ages that get mixed up, especially in early childhood, and then run **Recognize faces only** again. Each confirmed photo gives digiKam a better reference for how that person looked at that age.

Current Limitations
~~~~~~~~~~~~~~~~~~~

- **Automatic suggestions only**: the birth date checks apply only to suggestions made by a face scan. Names that you assign to faces by hand are never checked or changed. This is a deliberate design decision.

- **Capture dates**: the feature depends on the capture date of each photo. With **Only trust capture dates from metadata** on, photos without a date in their metadata, such as many scans, screenshots and edited copies, are not filtered by the birth date rule. Setting the correct date with the :ref:`Time Adjust <time_adjust>` tool, from :menuselection:`Item --> Adjust Time & Date`, gives the feature a date to use.

- **Birth dates only**: there is no date of death or last seen date, so nothing stops a person from being suggested for photos taken after their death.

- **Close ages**: twins and siblings close in age get little help, because their ages in any photo are the same or nearly the same.

- **Few reference photos**: a person with only a few confirmed photos at a given age may still lose to a look-alike relative with many photos at that age.

- **Approximate dates**: a wide uncertainty on an approximate birth year weakens the firm rule, since digiKam uses the earliest possible date.

- **Rechecks**: after a birth date change, only unconfirmed suggestions are rechecked, and confirmed faces that predate the birth date are not flagged in the interface. There is no maintenance tool yet to recheck the whole collection at once.

- **Face training after migration**: :ref:`Database Migration <database_migration>` copies birth dates, but not the face recognition training. Rebuild it afterwards with :menuselection:`Tools --> Maintenance...`, by checking **Face engine management** and then **Rebuild all training data**.

- **Varying counts**: **Recognize faces only** processes only the images that still have unknown faces, so the number of suggestions can vary a little between runs.

Special Cases
-------------

Occasionally, you may encounter special cases where the recommended face detection settings don't yield the best results. In those cases, you should tune the detection settings for a single image or small group of images.  It is not recommended to change the default settings for normal use, and it is recommended to change the settings back to their default values when you're done with special cases.

- **Large Group Photos**: You may have images of large groups of people, and you want to generate a face tag for every person in the image. Setting the **Detection Accuracy** to 1, and setting the **Face size** to **Extra Small** should detect most, if not all of the faces in the image.  This will also incorrectly tag more areas of the image as faces (false positives).

- **Portraits**: When shooting portraits from the shoulder up, especially with modern high-resolution cameras over 40 megapixels, face recognition may not detect the face or may tag multiple areas of a single face. Setting the **Detection Accuracy** to 8, and setting the **Face size** to **Extra Large** will detect only the face, and eliminate false positive tag regions.

- **Low Quality**: digiKam intentionally filters out faces that are too small, blurry, and of poor quality. This ensures that only high-quality samples are used to train the face recognition engine, improving accuracy and reliability. To optimize face recognition, use only high-quality images with clear, well-defined faces for training. Avoid including small, blurry, or low-resolution images in your workflow.

