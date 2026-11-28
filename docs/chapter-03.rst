======================================================
Chapter 3: Basic HTML Structure and Document Flow
======================================================

.. contents:: Table of Contents
   :local:
   :depth: 2

Structure Overview
==================

Building reports with **PSWriteHTML** relies on a clear, hierarchical layout engine based on PowerShell script blocks (``{ ... }``). Understanding how components wrap inside one another allows you to build everything from a quick single-page summary table to a complex, multi-tab executive dashboard.

This chapter details the fundamental document containers, structural scope rules, page configuration options, and the general flow of a PSWriteHTML script.


The Component Hierarchy Model
=============================

PSWriteHTML enforces a top-down structural sequence. Each element acts as a visual container for the elements beneath it.

.. code-block:: text

   Document Container    ──>  New-HTML
      └── Tab Container  ──>      ├── New-HTMLTab (Page / Tab Level)
         └── Section     ──>      │     └── New-HTMLSection (Row / Banner Level)
            └── Panel    ──>      │           └── New-HTMLPanel (Card / Content Container)
               └── Content ──>    │                 ├── New-HTMLTable
                                  │                 ├── New-HTMLChart
                                  │                 └── New-HTMLText

Container Levels Explained
--------------------------

1. **Root Container (New-HTML):** The mandatory parent wrapper. Configures global settings, file output path, HTML header metadata, themes, and CSS imports.
2. **Tabs (New-HTMLTab):** Primary navigation containers. Each tab generates a top-level tab button to switch between independent views within the same HTML file.
3. **Sections (New-HTMLSection):** Horizontal grouping rows within a tab. Sections organize content vertically and can feature section header titles.
4. **Panels (New-HTMLPanel):** Content cards inside a section. Panels hold visual widgets such as tables, charts, diagrams, or free-form text blocks, arranging them into structured columns or grid blocks.


.. figure:: images/03-example-tabs.png
   :alt: Example of PSWriteHTML Tabbed Interface
   :align: center
   :width: 80%

   A tabbed dashboard built from nested PSWriteHTML layout commands.



Core Syntax: Script Block Nesting
=================================

PSWriteHTML utilizes a nested **PowerShell DSL (Domain-Specific Language)** structure. Instead of building HTML tags
manually, you nest PowerShell script blocks (``{ ... }``) within parent components.



Basic Syntax Pattern
--------------------

.. code-block:: powershell

   New-HTML -FilePath "C:\Reports\Dashboard.html" -Title "My First Report" {
       New-HTMLTab -Name "Overview" {
           New-HTMLSection -HeaderText "System Overview" {
               New-HTMLPanel {
                   New-HTMLText -Text "Welcome to the automated system dashboard."
               }
           }
       }
   }

.. note::
   The curly braces ``{ ... }`` define the scope of each container. Indenting nested blocks makes complex reports significantly easier to maintain and troubleshoot.


Configuring Document-Level Properties (``New-HTML``)
====================================================

The `New-HTML <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTML.md>`_ cmdlet controls global document behaviors, including output file path, title, theme,
and asset resolution. It is the only mandatory cmdlet in a PSWriteHTML script, except for Out-HtmlView.


.. hint::
   You can see the official reference pages for all the PSWriteHTML commands with a complete list of parameters and their descriptions on the
   `online GitHub repository <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs>`_.
   
   

Key parameters include:

Output Controls
---------------

* **-FilePath:** Specifies the absolute or relative target path for the saved ``.html`` file.
  If ``-FilePath`` is omitted, the module generates a temporary file in the system's temp directory.
* **-Show:** Switch parameter that automatically launches the default web browser upon file creation.
  You can also use ``-ShowHTML`` which is an alias for the same functionality.
* **-Title:** Sets the HTML ``<title>`` tag displayed in browser tabs.

HTML generation Options
-----------------------

* **-Online or -Online:$true** Loads web assets (Bootstrap, DataTables, FontAwesome) from Internet via public CDN URLs.
* **-Online:$false** Embeds all static script assets  in the HTML file itself (ideal for air-gapped environment reporting). [default if not specified]


Simple Example of PSWriteHTML usage
===================================

Here is a first example of its usage:

.. literalinclude:: sources/chapter-03-first-report.ps1
   :language: powershell

It produces a simple data table, as shown below:

.. figure:: images/chapter-03-first-report.png
   :alt: Rendered Header Customization Example
   :align: center

   A first PSWriteHTML report rendered from a PowerShell script.


Building Your First Complete Report
===================================

The following complete script demonstrates how to query Windows services, disk drives, and system uptime, then render them into a formatted multi-panel single-tab report.

.. literalinclude:: sources/chapter-03-local-node-assessment.ps1
   :language: powershell

.. figure:: images/chapter-03-local-node-assessment.png
   :alt: Rendered Table Output Example
   :align: center
   :width: 80%

   Resulting table presentation created by nesting `New-HTMLTable` within `New-HTMLPanel` containers.

Deep Dive: Online vs. Offline Resource Embedding
================================================

One of the most critical architecture features of PSWriteHTML is how it handles web assets (JavaScript libraries, CSS stylesheets, and font glyphs).
Understanding this mechanism ensures your reports function reliably across both internet-connected and air-gapped enterprise environments.

Online Mode 
---------------------

When generating a document explicitly using ``-Online``:

* **Mechanism:** The generated HTML file includes lightweight link tags pointing to high-speed public Content Delivery Networks (CDNs) for DataTables,
  FontAwesome, ApexCharts, and jQuery.
* **File Size:** Output `.html` files remain tiny—often under **50 KB**—because no asset binaries are stored inside the document.
* **Best Used For:** Internal dashboards hosted on corporate web servers where endpoint devices have open internet access.

Offline Mode (100% Self-Contained Output) (Default)
----------------------------------------------------

When building reports for secure, isolated, or air-gapped networks, do not add the ``-Online`` switch. Alternatively, specify the ``-Online:$false``
switch parameter to ``New-HTML``:

.. code-block:: powershell

   New-HTML -Title "Air-Gapped Infrastructure Report" -FilePath "C:\Reports\Status.html" -Online:$false {
       ...
   }

In these cases, PSWriteHTML changes how it builds the document:

1. **Local File Extraction:** Instead of referencing external CDN URLs, the engine reads the bundled JavaScript libraries, CSS stylesheets, and web font
   files directly from the installed PSWriteHTML module directory on your build server.
2. **Base64 Encoding & Inlining:** The engine reads the raw CSS, JS, and font binaries, converts them into Base64 data strings, and embeds
   them **directly inline** within ``<style>`` and ``<script>`` tags inside the single HTML output document.
3. **Zero External Dependencies:** No secondary asset folders, subdirectories, or auxiliary `.css`/`.js` files are created alongside your output file.

Key Architectural Takeaway
--------------------------

Because Offline mode creates a **single, 100% self-contained HTML file**, you can copy, relocate, or host that single `.html` file anywhere:

* You can move it to an isolated IIS server without needing to copy accompanying asset subfolders.
* You can attach it to an email, open it from a USB drive, or view it on an isolated machine with no network connection.
* All table sorting, search filtering, dynamic charts, and vector icons will function completely offline.

.. note::
   Because all JavaScript engines and vector fonts are embedded into the file, an Offline report file size typically starts around **2 MB to 5 MB**.
   For high-density reporting, this trade-off guarantees total portability across secure subnets.



Common Document Flow Mistakes
=============================

1. **Orphaned Content Cmdlets:**
   Placing a ``New-HTMLTable`` or ``New-HTMLText`` directly inside ``New-HTML`` without a surrounding ``New-HTMLTab`` or ``New-HTMLSection`` can cause formatting misalignment or missing element styles.

2. **Unclosed Braces:**
   Omitting a closing script block brace ``}`` breaks PowerShell syntax parsing. Always verify brace matching when adding deep nesting levels.

3. **Mixing Data Collection inside DSL Blocks:**
   For performance and readability, gather all data into variables **before** calling ``New-HTML``. Executing heavy PowerShell cmdlets (like ``Get-ADUser``) directly inside nested script blocks slows down document construction and complicates debugging.

----

**Next Chapter:** :doc:`Chapter 4: Working with DataTables and Data Grids <chapter-04>`

Miscellaneus commands for chapter 3
-----------------------------------

* `Add-HTML <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/Add-HTML.md>`_ — Adds HTML content to the email body.
* `Add-HTMLScript <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/Add-HTMLScript.md>`_ — Adds JavaScript content to the HTML body.
* `New-HTMLAnchor <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLAnchor.md>`_ — Creates a new HTML anchor element.
* `New-HTMLCodeBlock <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLCodeBlock.md>`_ — Creates a new HTML code block with customizable settings for syntax highlighting.
* `New-HTMLContainer <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLContainer.md>`_ — Creates a new HTML container element with customizable options.
* `New-HTMLDate <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLDate.md>`_ — Outputs a date with a data attribute for live "time ago" calculation or custom display via Moment.js.
* `New-HTMLFooter <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLFooter.md>`_ — Building block for use within New-HTML. Provides ability to define footer.
* `New-HTMLFrame <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLFrame.md>`_ — Allows to inline other HTML files into the current HTML file.
* `New-HTMLHeader <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLHeader.md>`_ — Building block for use within New-HTML. Provides ability to define header.
* `New-HTMLHeading <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLHeading.md>`_ — Creates a new HTML heading with customizable options.
* `New-HTMLHorizontalLine <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLHorizontalLine.md>`_ — Creates a horizontal line in HTML.
* `New-HTMLList <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLList.md>`_ — Creates an HTML list with customizable styling options.
* `New-HTMLListItem <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLListItem.md>`_ — Creates a new HTML list item with customizable styling options.
* `New-HTMLLogo <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLLogo.md>`_ — Creates a new HTML logo with specified parameters.
* `New-HTMLMain <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLMain.md>`_ — Defines the body HTML content. By default this is not required, but can be useful when header and footer are used to explicitly define the main content.
* `New-HTMLMarkdown <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLMarkdown.md>`_ — Creates HTML content from Markdown text with customizable options.
* `New-HTMLPage <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLPage.md>`_ — Creates a new HTML page with specified content, name, title, file path, and ID.
* `New-HTMLTag <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLTag.md>`_ — Creates a new HTML tag with specified attributes and content.
* `New-HTMLTextBox <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLTextBox.md>`_ — Adds text to HTML where each line in TextBlock is treated as next line (adds BR to each line)
* `Save-HTML <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/Save-HTML.md>`_ — Saves HTML (text) to a file. Can be used with conjucncton with New-HTML.
