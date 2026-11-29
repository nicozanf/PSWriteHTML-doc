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

Additional Calendar, Status, Summary, and QR Components
=======================================================

`New-HTMLCalendar <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLCalendar.md>`_ creates an interactive
calendar, and `New-CalendarEvent <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-CalendarEvent.md>`_ adds an
event to that calendar.
`New-HTMLQRCode <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLQRCode.md>`_ renders a QR code from the
configured text or URL.

Status and Summary Sections
---------------------------

`New-HTMLStatus <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLStatus.md>`_ creates a status section,
while `New-HTMLStatusItem <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLStatusItem.md>`_ adds an
individual status value, optional percentage, and icon.

For concise dashboard summaries,
`New-HTMLSummary <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSummary.md>`_ creates the summary container,
`New-HTMLSummaryItem <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSummaryItem.md>`_ adds a summary entry,
and `New-HTMLSummaryItemData <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSummaryItemData.md>`_ provides
the text and supporting information for that entry.

----

**Next Chapter:** :doc:`Chapter 9: Custom Styling, CSS, and Themes <chapter-09>`
