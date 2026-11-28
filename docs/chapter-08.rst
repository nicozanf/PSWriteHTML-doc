========================================================================
Chapter 8: Miscellaneous commandlets
========================================================================

.. contents:: Table of Contents
   :local:
   :depth: 2


Additional commandlets
=========================

In the preceding chapters, we explored the core functionalities of **PSWriteHTML** for creating interactive reports, dashboards, and visualizations. This
chapter introduces additional commandlets that enhance the module's capabilities, providing more flexibility and customization options for your HTML documents.

Using InfoCards with ``New-HTMLInfoCard``
----------------------------------------------

To display high-level KPIs, operational counters, or status summaries at the top of a dashboard, use
`New-HTMLInfoCard <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLInfoCard.md>`_ . InfoCards support
icons (emojis, FontAwesome), custom colors, subtitle text, and distinct visual styles:

* **-Styles:** ``Standard``, ``Compact``, ``Fixed``, ``Classic``, ``NoIcon``.
* **-ShadowIntensity:** ``None``, ``Subtle``, ``Normal``, ``Bold``, ``ExtraBold``, ``Custom`` (with ``-CustomShadowColor``).
* **-Icon:** Icon to display on the card. Can be an emoji (like 👥, 🔒, 💪).
* **-IconSolid, -IconRegular, -IconBrands:** Use FontAwesome icons with different styles

.. code-block:: powershell

.. literalinclude:: sources/chapter-08-infocards.ps1
   :language: powershell

This is the result:

.. figure:: images/chapter-08-infocards.png
   :alt: Rendered InfoCard Example
   :align: center

   Dashboard information cards displaying high-level operational metrics.




----

**Next Chapter:** :doc:`Chapter 9: Custom Styling, CSS, and Themes <chapter-09>`

Miscellaneus commands for chapter 8
-----------------------------------

* `New-CalendarEvent <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-CalendarEvent.md>`_ — Allows adding new calendar events to calendar
* `New-HTMLCalendar <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLCalendar.md>`_ — Creates a new HTML calendar using FullCalendar library.
* `New-HTMLQRCode <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLQRCode.md>`_ — Creates an HTML QR code with specified parameters.
* `New-HTMLStatus <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLStatus.md>`_ — Creates a new HTML status section with customizable content.
* `New-HTMLStatusItem <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLStatusItem.md>`_ — Adds a status entry with a status value and optional percentage and icon.
* `New-HTMLSummary <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSummary.md>`_ — Creates a new HTML summary section with customizable content.
* `New-HTMLSummaryItem <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSummaryItem.md>`_ — Creates a new HTML summary item with specified parameters.
* `New-HTMLSummaryItemData <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSummaryItemData.md>`_ — Creates a new HTML summary item data with specified text and information.
