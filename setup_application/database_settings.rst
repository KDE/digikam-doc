.. meta::
   :description: digiKam Database Settings
   :keywords: digiKam, documentation, user manual, photo management, open source, free, learn, easy, database, setup, mariadb, sqlite, postgresql, migration, local, remote, server

.. metadata-placeholder

   :authors: - digiKam Team

   :license: see Credits and License page for details (https://docs.digikam.org/en/credits_license.html)

.. _database_settings:

:ref:`Database Settings <setup_application>`
============================================

.. contents::

The **Database** options for digiKam are set from :menuselection:`Settings --> Configure digiKam... --> Database page`.

.. note::

    For an introduction to internal data storage, please refer to the :ref:`Database <database_intro>` section of the Getting Started chapter.

.. _sqlite_database:

.. index:: single: SQLite

The SQLite Database
-------------------

`SQLite <https://sqlite.org/>`_ is a relational database management system, written in the C programming library. SQLite is not directly comparable to client/server SQL database engines such as MariaDB or PostgreSQL. Rather, it is an SQL database engine that is embedded in an end program. SQLite reads and writes directly to ordinary disk files. SQLite is almost always the best solution for device-local storage with low write-concurrency and less than a terabyte of content. SQLite is fast and reliable and it requires no configuration or maintenance. It keeps things simple. SQLite "just works".

By default, digiKam uses SQLite as its back-end for storing important metadata and thumbnails. digiKam stores information into four SQLite files:

    ============== =============================
    Database       File-Name
    ============== =============================
    **Core**       :file:`digikam4.db`
    **Thumbs**     :file:`thumbnails-digikam.db`
    **Similarity** :file:`similarity.db`
    **Faces**      :file:`recognition.db`
    ============== =============================

To keep your application running fast and smooth, you should periodically check and optimize your databases: select :menuselection:`Tools --> Maintenance...` and then **Perform Database Cleaning**. See the
:ref:`Database Cleaning <maintenance_database>` section of the Maintenance Tools chapter for details.

The `SQLite Browser <https://sqlitebrowser.org/>`_, is a high quality and easy to use visual tool for managing database objects, that we highly recommend. For Ubuntu and its derivatives, it can be installed using `sudo apt install sqlitebrowser`. Then you can switch to the directory where the digiKam databases are stored in order to visualize the database contents.

.. note::

    For best performance, store the digiKam databases on the fastest hardware available (such as an SSD or NVMe drive) with plenty of free space. This is especially important for the thumbnails database. A remote file system such as NFS cannot be used here: for performance and technical reasons, SQLite cannot use network media. The SQLite databases should not be located on a USB drive, and the FAT32 file system must not be used.

The SQLite database files can be found in the *collection* folder that you added to digiKam. (By default, if you add your “Pictures” collection, the database files will be present in the :file:`~/Pictures` folder).

.. figure:: images/setup_database_sqlite.webp
    :alt:
    :align: center

    The digiKam SQLite Configuration Page

.. _mariadb_database:

The **WAL** SQLite mode is a very important option that we recommend you turn on with large databases to optimize transactions and improve performance.

The MariaDB Database
--------------------

.. index:: single: MariaDB

MariaDB Versus SQLite
~~~~~~~~~~~~~~~~~~~~~

`MariaDB <https://en.wikipedia.org/wiki/MariaDB>`_ server is a community-developed fork of MySQL server. Started by core members of the original MySQL team, MariaDB actively works with outside developers to deliver the most featureful, stable, and sanely licensed open SQL server in the industry.

MariaDB use has overtaken MySQL for a few basic reasons:

    - MariaDB development is more open and vibrant.
    - More cutting edge features.
    - More storage engines.
    - Better performance.
    - Compatible and easy to migrate.


Starting with **digiKam 9.2.0**, **MySQL is no longer supported**. digiKam now exclusively supports **MariaDB** as its relational database management system for users who require a client-server database solution.

digiKam provides support for the popular MariaDB database engine. Of course, you might wonder why you’d want to switch to MariaDB when SQLite already does a good job of managing the data? MariaDB offers many advantages for storing digiKam data, especially when collections include **more than 500,000 items**. With such large collections, SQLite can introduce latency which slows down the application.

.. note::

    With **WAL** option enabled, SQLite can be easily used for more than 500,000 items, especially with an SSD or NVMe storage. It may even be faster than MariaDB and more stable. See `this page <https://www.sqlite.org/wal.html>`_ for technical details. Long-time digiKam users report managing more than 1M items without problems with this configuration.

.. tip::

    If you use a former MySQL database created with an older digiKam version, we highly recommend migrating to MariaDB. You can migrate to MariaDB following `this tutorial <https://mariadb.com/docs/server/server-management/install-and-upgrade-mariadb/migrating-to-mariadb/moving-from-mysql/mysql-to-mariadb-migration-the-master-guide>`_.

Using MariaDB as digiKam’s database back-end allows you to store the data on local as well as remote servers. MariaDB Internal can be used to replace the local SQLite storage, and MariaDB Server can be used on media stored on a remote server. This way, you can use multiple digiKam installations (for instance, on your notebook and PC) to access and manage your photo collections. You can also use MariaDB tools to backup and analyze digiKam’s data.

To switch from SQLite to MariaDB database, go to :menuselection:`Settings --> Configure digiKam...` and then under **Database** section, select a database from the drop down list.

    - **MariaDB Internal**: This allows to run an internal database server on your system. digiKam uses Unix socket for the connection.

    - **MariaDB Server**: Use this if your data is on a remote server and you’re on a different machine trying to access the collection.

.. note::

    The digiKam MariaDB schema stores the tag names with the case-insensitive ``utf8_general_ci`` collation. This collation does not distinguish upper/lower case letters and considers accented letters equal to their base letters (for example **a=ä**, **o=ö**, **u=ü**, **e=é**). Two tags whose names differ only by case or by an accented letter are therefore treated as identical by the database and cannot coexist under the same parent tag: when you create such a tag, the existing tag is used instead (before digiKam 8.3.0, an error was reported). SQLite does not have this limitation: tag names are compared case-sensitively and accented letters are distinct. If you need tags that differ only by an umlaut or an accent, consider using SQLite as database back-end (see the note about the WAL option above), or use the usual transcription of the umlauts (**AE**, **OE**, **UE**).

.. _mariadb_internal:

The MariaDB Internal Server
~~~~~~~~~~~~~~~~~~~~~~~~~~~

digiKam tends to slow down when using a large collection (size **greater than 500,000 items**) hosted on a hard drive (HDD - not an SSD or NVMe device) with the SQLite database. To avoid the delay and maintain efficiency, digiKam provides the option of using **MariaDB Internal**. To be clear, this isn’t an actual server, or a public network. Instead, it is a server that runs only while the application is running.

Internal server creates a separate database that can be accessed in Linux (only while application is running) using the command:

.. code-block:: text

    mariadb --socket=/home/[user_name]/.local/share/digikam/db_misc/mysql.socket digikam

Or in windows the command (or using `HeidiSQL <https://en.wikipedia.org/wiki/HeidiSQL>`_ with the following settings):

.. code-block:: text

	mariadb -u root --port 3307
    
The internal server uses three MariaDB Binary Tools: :file:`mariadb_install_db`, :file:`mariadbadmin`, and :file:`mariadbd`. You can configure their locations in the configuration dialog. digiKam will try to find these binaries automatically if they’re installed on your system.

.. figure:: images/setup_database_mariadbinternal.webp
    :alt:
    :align: center

    The digiKam MariaDB Internal Configuration Page

.. _mariadb_remote:

The MariaDB Remote Server
~~~~~~~~~~~~~~~~~~~~~~~~~

Obviously, access to a MariaDB server is required to use digiKam with a remote MariaDB. You can install MariaDB easily using `this link <https://www.cherryservers.com/blog/how-to-install-and-start-using-mariadb-on-ubuntu-20-04>`_.

Follow the instructions below, if you don’t have a dedicated user account and a digiKam database already set up. Run the commands in the MariaDB server prompt, after replacing *password* with a strong one of your choice. The account only needs full privileges inside the digiKam databases, where digiKam creates and updates its tables, indexes, and triggers. No privileges on other databases and no global server privileges are required.

.. note::

    You can select any database name. (Here it is, *digikam*). Just remember to fill in the database name correctly in Core, Thumbs, Similarity, and Face database names from the dialog box shown below. If you use separate database names for the thumbnails, face recognition, or similarity data, repeat the ``CREATE DATABASE`` and ``GRANT`` lines for each name.

.. code:: sql

    CREATE USER 'digikam'@'localhost' IDENTIFIED BY 'password';
    CREATE DATABASE digikam;
    GRANT ALL PRIVILEGES ON digikam.* TO 'digikam'@'localhost';
    FLUSH PRIVILEGES;

.. note::

    The host part of the account (here ``localhost``) must match the computer where digiKam runs, as seen by the server. If digiKam connects from another computer on your local network, replace it with that computer's host name or IP address, or with a restricted network pattern such as ``'192.168.1.%'``. Do not use ``'%'``, which would allow connections from anywhere.

.. note::

    If you have an enormous collection, it's recommended to start the MariaDB server with `mariadb --max_allowed_packet = 128M`

.. tip::

    If you have problems with a MariaDB server on a Ubuntu based Linux system, execute this additional command in the MariaDB prompt to enable the creation of SQL triggers.

    .. code:: sql

        SET global log_bin_trust_function_creators=1;

.. tip::

    If you want to run MariaDB server in a `docker <https://en.wikipedia.org/wiki/Docker_(software)>`_ image, you can set the necessary environment variables by opening a shell into the container using

    .. code:: bash
    
        docker exec -it mariadbcontainername bash

    and then set the variables required as needed, eg:

    .. code:: bash

        cat > /etc/mysql/mariadb.conf.d/50-digikam.cnf <<EOF
        [mysqld]
        max_allowed_packet=128MB
        log-bin=1
        log_bin_trust_function_creators=1
        EOF

    Restart the container and check to see if the variables have been set using

    .. code:: bash

        docker -it mariadbcontainername mariadb-admin variables -u root -p

Now, in digiKam, go to :menuselection:`Settings --> Configure digiKam...` and then under the **Database** section, select MariaDB Server from the drop down list.

.. figure:: images/setup_database_remotemariadb.webp
    :alt:
    :align: center

    The digiKam Remote MariaDB Configuration Page

Enter the IP address of your MariaDB server in the **Host Name** field and specify the correct port in the **Host Port** field (the default port is 3306).

Set the **Core Db Name** field to the name of the first database that is used to store photo metadata.

Set the **Thumbs Db Name** field to the name of the second database that is used to store the wavelet-compressed thumbnails. The path to store the thumbnails data can be stored locally (in a SQLite database) to prevent huge data exchange between the server and the application computer. Storing the thumbnails in remote can decrease the application performances and introduce time latency with large collections. Changing this value (from the local drive to remote or vice versa) will trigger a full scan of the collection.

Set the **Similarity Db Name** field to the name of the third database that is used to store the similarity finger-prints produced by the fuzzy search engine.

Set the **Face Db Name** field to the name of the last database that is used to store the face histograms for facial recognition.

To safely connect to the remote server, enter your MariaDB identification using the **User** and **Password** fields.

To check whether the database connection works properly, press the **Check Connection** button. If everything works as it’s supposed to, switch to the **Collections** sections, and add the directories containing your photos. Hit **OK**, and wait till digiKam populates the databases with data from your photos. This can take a while if you have a lot of items to register in the database.

There are some tips and recommendation to obtain the best results with a remote MariaDB database server.

- With a slow network, digiKam hangs a lot of the time, especially when the album contains many items **(>1,000)**. This issue depends on network performances. For example, the problem has been reproducible using Wifi connections. Switching to Ethernet to solve the problem.

- Storing the thumbnail database on your local drive increases speed significantly, especially with large collections.

- Also, if you have an enormous collection, you should start the MariaDB server with `mariadb --max_allowed_packet = 128M`. If you’re well acquainted with using MariaDB, you could also change your settings in :file:`my.ini` or :file:`~/.my.cnf` files.

.. warning::

    The locale used in the MariaDB server must be the same as the locale from the computer used to run digiKam to prevent problems with the common values saved in the tables of the database.

.. tip::

    When you run a connection test with the **Check Connection** button, if you receive a
    TLS/SSL relevant error message as **SSL is required, but the server does not support it**,
    try to add `skip-ssl=true` to the **Connection Settings** from the digiKam MariaDB database
    configuration dialog. This is not a bug in digiKam: the MariaDB connector attempts to
    establish an SSL connection by default, and this option disables it.

    Alternatively, on the server side, you can set the `use_ssl=false` option in the
    :file:`my.ini` or :file:`~/.my.cnf` configuration files.

.. _postgresql_database:

The PostgreSQL Database
-----------------------

.. index:: single: PostgreSQL

Starting with **digiKam 9.3.0**, digiKam also supports `PostgreSQL <https://en.wikipedia.org/wiki/PostgreSQL>`_ (version **13 or newer**) as a client-server back-end, alongside SQLite and MariaDB. PostgreSQL is a good fit for large collections hosted on a dedicated server, and for setups where several digiKam installations share one database server.

Two PostgreSQL modes are available. **PostgreSQL Internal** manages a private local cluster, while **PostgreSQL Server** connects to an external server installed and reachable through the network (a local Unix socket or localhost TCP also works). The internal mode is experimental and must be enabled at build time.

digiKam stores its four logical databases (Core, Thumbs, Similarity, Face) on the server. With an external server, they can be four separate physical databases, or one shared database with one PostgreSQL schema per logical database. digiKam creates missing schemas itself at connect time, so pre-creating them is optional.

.. _postgresql_internal:

PostgreSQL Internal Server
~~~~~~~~~~~~~~~~~~~~~~~~~~

The experimental **PostgreSQL Internal** mode initializes and starts a private local PostgreSQL cluster automatically. digiKam stops the server when the application closes and preserves the cluster data between restarts. No manual SQL initialization is required. The role and, on Windows, the SCRAM secret are managed automatically.

The internal cluster uses one physical database named *digikam*, with four schemas: *digikam_core*, *digikam_thumbs*, *digikam_face*, and *digikam_similarity*. These schemas store the Core, Thumbnails, Face, and Similarity logical databases respectively.

The connection security and binary prerequisites depend on the platform:

    - **Linux and macOS**: the server uses a private Unix socket with owner-only permissions and no TCP listener. On Linux and in the AppImage, install the PostgreSQL server tools separately. The macOS PKG bundle includes the server tools. If automatic detection fails, select :file:`initdb`, :file:`postgres`, and :file:`pg_ctl` in the configuration dialog.

    - **Windows**: the server uses SCRAM-SHA-256 authentication on ``127.0.0.1``, with port 5433 by default or an ephemeral port if 5433 is already occupied. The generated port and secret are persisted for subsequent restarts. Install PostgreSQL Server separately: the vcpkg build provides the client library and QPSQL driver, not the server tools. digiKam searches the versioned :file:`%ProgramFiles%/PostgreSQL/<version>/bin` directories.

The ``citext`` extension is required in every internal cluster. On Ubuntu and derivative Linux systems, install the ``postgresql-contrib`` package in addition to the server package. The macOS PKG bundle includes this extension. On Windows, verify that ``citext`` is available in the host PostgreSQL installation.

.. warning::

    The internal cluster is intended for the local digiKam installation only. Do not expose its Unix socket or TCP listener to other machines, and do not reuse its internal credentials for an external server.

.. _postgresql_remote:

PostgreSQL Remote Server
~~~~~~~~~~~~~~~~~~~~~~~~

The PostgreSQL role used by digiKam needs the **CREATE** privilege on the database, plus normal read/write rights: digiKam uses this privilege to create schemas and the ``citext`` extension at connect time. On servers older than PostgreSQL 13, ``citext`` is not a trusted extension and a database administrator must run ``CREATE EXTENSION citext;`` once.

Follow the instructions below if you do not have a dedicated role and database set up yet. Run the commands on the PostgreSQL server as an administrator, after replacing the values in angle brackets:

.. code:: sql

    CREATE USER digikam WITH PASSWORD 'password';
    CREATE DATABASE digikam OWNER digikam;

If you prefer one physical database per logical storage, repeat the ``CREATE DATABASE`` step for the thumbnails, similarity, and face databases. Otherwise, a single database is enough: digiKam keeps each logical database in its own schema.

Now, in digiKam, go to :menuselection:`Settings --> Configure digiKam...` and then under the **Database** section, select PostgreSQL Server from the drop down list.

Enter the host name of your PostgreSQL server in the **Host Name** field and specify the correct port in the **Host Port** field (the default port is 5432).

Set the database and schema names for the four logical databases in the expert settings. By default all four share one database named *digikam*, with schemas *digikam_core*, *digikam_thumbs*, *digikam_face*, and *digikam_similarity*.

To check whether the database connection works properly, press the **Check Connection** button.

To migrate an existing collection from SQLite or MariaDB to PostgreSQL, use the :ref:`Database Migration <database_migration>` tool: it copies the **Core** database to the PostgreSQL server. The **Thumbnails**, **Similarity**, and **Face** databases are not copied, but rebuilt afterwards with the :ref:`Maintenance Tools <maintenance_tools>`; see the note in the :ref:`Database Migration <database_migration>` section.

Database Type Criteria
----------------------

See the summary below to choose the right database type depending on your use case.

    ============== ================== ========== ====================================================================================================================
    Storage        Type               Items      Remarks
    ============== ================== ========== ====================================================================================================================
    HDD            SQLite             < 500K     **Warning: WAL is mandatory.**
    HDD            MariaDB-Internal   > 500K
    SSD            SQLite                        WAL is optional.
    SSD            MariaDB-Internal
    NVME           SQLite                        WAL is optional.
    NVME           MariaDB-Internal
    Removable      SQLite             < 500K     **Warning: WAL is mandatory. USB 3.1 minimum with NVMe drive.**
    Removable      MariaDB-Internal   > 500K     **Warning: USB 3.1 minimum with NVMe drive.**
    Network FS     SQLite                        **Prohibited: SQLite databases must be stored on local file system.**
    Network FS     MariaDB-Internal              **Prohibited: MariaDB databases must be stored on local file system.**
    Remote         MariaDB-Server                Gigabit Ethernet or higher is recommended.
    Remote         PostgreSQL-Server             Gigabit Ethernet or higher is recommended. PostgreSQL 13+ required.
    ============== ================== ========== ====================================================================================================================

.. glossary::

    HDD
        Hard Disk Drive.

    SSD
        Solid State Drive.

    NVMe
        Non-Volatile Memory.

    Removable
        External USB HDD/SSD/NVMe drive.

    Network FS
        Network File System mounted locally.

    Remote
        Network server as NAS (Network Attached Storage).

    WAL
        Write-Ahead Lock (SQLite database only).

.. note::

    Refer the :ref:`Digital Asset Management <storage_deterioration>` chapter for more details about media and data protection.

    Also refer to the :ref:`Collection Settings <collections_settings>` chapter for more details about how to configure your collections depending on your storage policy.

.. important::

    If you share the same **Removable** media for host databases and/or collections between different computers, you must have the same kind of operating system, the same mount paths everywhere (use symbolic links to resolve paths), and the same digiKam version everywhere to prevent conflicts with the database schema.

    If you use a common **Remote** server to host *databases and collections*, you must use the same digiKam version everywhere to prevent conflicts with database schema. Computers running different instantiations of digiKam cannot access a common database and collection at the same time.

    If you use a common **Remote** server to host collections, with the databases stored on individual computers, then different versions of digiKam can be used and digiKam sessions can run at the same time, accessing the common collections. But you'll need to take a care about concurrent accesses to file metadata, if you have turned this option on from the **Metadata Setup** page.

.. _database_migration:

Database Migration
------------------

digiKam comes up with an exclusive tool named **Database Migration**, that allows users to migrate their data. For example, the migration tool can help you move all your data from a SQLite database into a MariaDB database, or vice versa. Since digiKam 9.3.0, the tool can also migrate to and from PostgreSQL.

To migrate to another database, go to :menuselection:`Settings --> Database Migration...`. A dialog box appears:

.. figure:: images/setup_database_migration.webp
    :alt:
    :align: center

    The digiKam Database Migration Tool

Now choose the appropriate database types you want to convert to. Finally, click on **Migrate** button to convert the database from SQLite to MariaDB (or vice versa). Depending on the database size, this operation can take a while.

.. note::

    Only the digiKam **Core** database is migrated by this conversion process. This is intended: the other databases contain data that can be rebuilt from the collections, so they are created empty at the new location on the next digiKam start, and it is better to rebuild them with the :ref:`Maintenance Tools <maintenance_tools>` than to copy them. The **Thumbs** and **Similarity** databases will need to be created from scratch, for example with the **Rebuild Thumbnails** maintenance tool; until then, the images are displayed with generic thumbnails. The **Face** database needs a new scan for faces, and the previous face training data can be restored with the maintenance option **Rebuild the Training Data**.

.. _database_backup:

Database Backup Recommendation
------------------------------

For security reasons, planning a database backup using crontab over the network can help against device failures. A NAS or an external drive can also be used for backup.

Each database can be renamed with a different, unique name. This allows users to backup only what is needed. For instance, renaming **Core** database as *digiKam_Core*, allows you to backup only this database, which is the most important file. **Thumbnails**, **Similarity** and **Face Recognition** databases can always be regenerated from scratch.

The chapter about digiKam :ref:`Maintenance Tools <maintenance_tools>` will explain how to maintain the database contents and how to synchronize the collections with information in the databases (and vice versa).

.. _database_stats:

Database Statistics
-------------------

digiKam provides a unique tool to show the statistics from your collections. It includes count of images, videos (including individual count by image format), tags etc. this also includes the **Database Backend** (Sqlite, MariaDB, or PostgreSQL) and the **Database Path** (where your collection is located).

You can view your statistics by going to :menuselection:`Help --> Database Statistics...`. A dialog box like this will appear:

.. figure:: images/setup_database_statistics.webp
    :alt:
    :align: center
    :width: 250 px

    The digiKam Database Statistics Dialog
