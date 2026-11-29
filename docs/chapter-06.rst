========================================================================
Chapter 6: Organizing Content with Tabs, Sections, and Panels
========================================================================

.. contents:: Table of Contents
   :local:
   :depth: 2

Report Structure Overview
=========================

As reports grow in scope and complexity, structure becomes as vital as the data itself. **PSWriteHTML** provides a
modular, responsive layout engine based on a hierarchical grid model. 

By strategically combining **Tabs**, **Sections**, **Panels**, and **Columns**, you can transform long, overwhelming
operational logs into structured, executive-ready dashboards.

We've already introduced the basic building blocks in Chapter 3, but this chapter delves deeper into advanced layout techniques,
best practices for multi-tab navigation, and strategies for creating visually appealing, data-rich reports.

Layout Architecture Deep-Dive
=============================

The layout engine uses a nested container model that flows from top-level navigation down to individual content cards:

.. code-block:: text

   New-HTML
   └── New-HTMLTab (Top Navigation)
       └── New-HTMLSection (Horizontal Row)
           └── New-HTMLPanel (Card Container)
               └── Content Widgets (Tables, Charts, Text, Diagrams)

Component Responsibilities
--------------------------

* **New-HTMLTab:** Acts as the primary top-level menu item. Each tab hides or shows full logical sub-pages without reloading
  the browser.
* **New-HTMLSection:** Functions as a full-width horizontal row or banner within a tab. Sections isolate distinct reporting
  topics (e.g., "CPU Metrics" vs "Memory Usage").
* **New-HTMLPanel:** Acts as a floating card or column block within a section. Panels wrap specific tables, charts, or text
  blocks with clean borders and background padding.


Mastering Tabs (``New-HTMLTab``)
================================

`New-HTMLTab <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HtmlTab.md>`_  lets you pack dozens of metrics
into a single standalone HTML document while keeping the viewport clutter-free.

Tab Customization Options
-------------------------

* **-Name:** Text displayed on the navigation button.
* **-IconSolid / ``-IconRegular`` / ``-IconBrands``:** Adds a `FontAwesome <https://fontawesome.com/>`_ icon to the tab title
  (e.g., ``-IconSolid 'server'``  or ``-IconBrands 'windows'``).
* **-IconColor:** Hex or color text for the FontAwesome icon (e.g., ``-IconColor 'Red'`` or ``-IconColor '#FF0000'``).

Direct Tab Navigation
---------------------

.. versionadded:: 1.45.0

When a tab is selected, PSWriteHTML keeps the tab available through the page URL hash. Opening the same report with that
hash restores the selected tab. This applies to the first tab as well, so tab state can be bookmarked or linked directly.

Top navigation also adapts to narrow screens: it switches to a drawer-style menu and dropdowns remain scrollable, keeping
links reachable in embedded reports and on smaller displays.

Tab Icon Example
----------------


.. literalinclude:: sources/chapter-06-tabs.ps1
   :language: powershell

This is the result:

.. figure:: images/chapter-06-tabs.png
   :alt: Rendered Tab Example
   :align: center

   A report organized with tabbed navigation.

We'll see later in Chapter 9 (:ref:`Example: Making the Selected Tab Stand Out <chapter-09-selected-tab-example>`) how to apply custom styles to highlight the currently selected tab with a
custom colors and even 3D effects.

Section & Column Grid Layouts  (``New-HTMLPanel`` and ``New-HTMLSection``)
==========================================================================

By default, every `New-HTMLPanel <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLPanel.md>`_ added inside a
`New-HTMLSection <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSection.md>`_ expands to fill the available width. When multiple
panels are placed within the same section, PSWriteHTML automatically arranges them into multi-column side-by-side card grids.

Creating Multi-Column Layouts
-----------------------------

To create a 2-column or 3-column dashboard row, place multiple `New-HTMLPanel <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLPanel.md>`_
blocks inside a single `New-HTMLSection <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSection.md>`_.


.. literalinclude:: sources/chapter-06-panels.ps1
   :language: powershell

This is the result:

.. figure:: images/chapter-06-panels.png
   :alt: Rendered Panel Example
   :align: center

   Three panels placed inside a single section, automatically flowing into an aligned multi-column grid


Collapsible Sections
--------------------

For detailed logs or secondary diagnostic details that do not need to be visible immediately, make a section collapsible with the switch ``-CanCollapse`` and start it
collapsed with the related switch ``-Collapsed``:

.. code-block:: powershell

   New-HTMLSection -HeaderText "Advanced Active Directory Diagnostics" -CanCollapse -Collapsed {
       New-HTMLPanel {
           New-HTMLText -Text "Detailed diagnostic logs and raw output parameters..."
       }
   }

Collapsible section controls use external script handlers, so they continue to work in reports served under restrictive
script policies and in both Online and offline HTML reports.

Panel Styling & Backgrounds
---------------------------

You can highlight critical information by applying custom background shades or text styles directly to panels:

* **-BackgroundColor:** Hex code or CSS color name for the panel background.
* * **-HeaderText on New-HTMLSection:** Adds a header above the section, which can also be made collapsible.
  

Complete Operational Dashboard Example
======================================

The following script combines multi-tab navigation, FontAwesome icons, status badges, multi-column sections, and a collapsible diagnostic section:

.. literalinclude:: sources/chapter-06-full.ps1
   :language: powershell

This is the result:

.. figure:: images/chapter-06-full.png
   :alt: Rendered Full design Example
   :align: center

   A complete operational dashboard with tabs, panels, icons, and collapsible content.

Additional Navigation and Interactive Components
================================================

Use `New-HTMLAccordion <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLAccordion.md>`_ to create a
collapsible accordion and `New-AccordionItem <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-AccordionItem.md>`_
to define each expandable item.

For rotating content, `New-HTMLCarousel <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLCarousel.md>`_
creates the carousel and `New-CarouselSlide <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-CarouselSlide.md>`_
adds an individual slide with content and appearance settings.

Navigation Components
---------------------

`New-HTMLNav <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLNav.md>`_ creates a standard navigation
menu, while `New-HTMLNavTop <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLNavTop.md>`_ creates a top
navigation bar and `New-HTMLNavFloat <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLNavFloat.md>`_
creates a floating menu.
`New-NavTopMenu <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-NavTopMenu.md>`_,
`New-NavItem <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-NavItem.md>`_, and
`New-NavLink <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-NavLink.md>`_ define menu entries and nested links.
The `New-NavFloatWidget <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-NavFloatWidget.md>`_ and
`New-NavFloatWidgetItem <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-NavFloatWidgetItem.md>`_ helpers
create additional floating navigation widgets.

Tabs, Timelines, and Notifications
----------------------------------

`New-HTMLTabPanel <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLTabPanel.md>`_ builds a tabbed panel
and `New-HTMLTabPanelColor <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLTabPanelColor.md>`_ customizes
its colors.
`New-HTMLSectionScrolling <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSectionScrolling.md>`_ and
`New-HTMLSectionScrollingItem <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSectionScrollingItem.md>`_
create vertically scrolling sections.

Use `New-HTMLTimeline <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLTimeline.md>`_ with
`New-HTMLTimelineItem <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLTimelineItem.md>`_ for chronological
events, `New-HTMLToast <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLToast.md>`_ for notifications,
and `New-HTMLWinBox <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLWinBox.md>`_ for a customizable window.

Wizard Steps
------------

`New-HTMLWizard <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLWizard.md>`_ creates a wizard,
`New-HTMLWizardStep <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLWizardStep.md>`_ adds a step,
and `New-HTMLWizardColor <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLWizardColor.md>`_ customizes the
wizard color scheme.

Layout Design Rules
===================

1. **Keep Related Metrics Grouped:** Use a single ``New-HTMLSection`` for metrics that need side-by-side visual comparison (e.g., Disk Space and Disk I/O).
2. **Limit Primary Tabs:** Limit top-level tabs to 5–7 items to prevent tab-bar wrapping on lower-resolution screens.

----

**Next Chapter:** :doc:`Chapter 7: Network Diagrams, Flowcharts, and Visualizations <chapter-07>`
