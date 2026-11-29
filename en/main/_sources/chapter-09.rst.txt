========================================================================
Chapter 9: Custom Styling, CSS, and Themes
========================================================================

.. contents:: Table of Contents
   :local:
   :depth: 2

Styling Overview
================

While **PSWriteHTML** ships with clean, modern styling out of the box, enterprise environments often require matching corporate design standards,
applying dark modes, or injecting custom typography and custom headers.

This chapter details how to inject custom CSS, apply custom typography, use FontAwesome icons, and override component styling directly using
PowerShell DSL parameters.



Document-Level Theme Configuration
==================================

The root `New-HTML <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTML.md>`_ cmdlet provides the document container for
component-level styling and custom CSS. Header colors are configured on sections or through the corresponding style cmdlets.

Built-in Themes & Header Colors
-------------------------------

You can alter section colors directly with supported `New-HTMLSection <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSection.md>`_ 
parameters:

* **``-HeaderBackGroundColor``:** Sets the background color of a section header (Hex, RGB, or standard CSS color names).
* **``-HeaderTextColor``:** Controls the font color of a section header.
* **``-BackgroundColor``:** Sets the background color of a section (Hex, RGB, or standard CSS color names).

Basic Color Override Example
----------------------------

.. code-block:: powershell

   New-HTML -TitleText "Corporate Security Audit" -FilePath "Audit.html" -ShowHTML {
       
       New-HTMLTab -Name "Overview" {
           New-HTMLSection -HeaderText "Executive Summary" `
                          -HeaderBackGroundColor "#309135" `
                          -HeaderTextColor "#e01965" -BackgroundColor "lightyellow" {
               New-HTMLPanel {
                   New-HTMLText -Color Amazon -Text "All perimeter checks passed corporate baseline guidelines."
               }
           }
       }
   }


Custom CSS Injection (``Add-HTMLStyle``)
=========================================

For fine-grained visual control, PSWriteHTML uses the `Add-HTMLStyle <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/Add-HTMLStyle.md>`_ 
function allows you to add CSS styles to HTML documents in various ways such as inline styles, external stylesheets,and content from files or strings.


Injecting Raw CSS
-----------------

Pass custom CSS rules to ``Add-HTMLStyle -Placement Header -Content`` to override fonts, table borders, panel padding, or background gradients
across the entire page:

.. code-block:: powershell

   # Define custom CSS rules for the entire document 
   $CustomStyles = @"
       body {
           font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
           background-color: #f4f6f9;
       }
       .card {
           border-radius: 8px !important;
           box-shadow: 0 4px 6px rgba(0,0,0,0.1);
       }
       h1, h2, h3 {
           color: #1a202c;
       }
   "@

   New-HTML -TitleText "Custom Styled Report" -FilePath "CustomCSS.html" -Show {
       Add-HTMLStyle -Placement Header -Content $CustomStyles

       New-HTMLTab -Name "Dashboard" {
           New-HTMLSection -HeaderText "Custom UI Styling" {
               New-HTMLPanel {
                   New-HTMLText -Text "This panel features custom rounded corners and subtle dropshadows."
               }
           }
       }
   }


Component-Level Styles
----------------------

Use ``Add-HTMLStyle`` **inside** the script block passed to New-HTML to add CSS to the generated document:

.. code-block:: powershell

   New-HTML -TitleText "Scoped Styling" -FilePath "ScopedStyle.html" -Show {
       
       # Inject scoped CSS rule inside HTML head
       Add-HTMLStyle -Placement Header -Content @'
           .custom-highlight {
               background-color: #fff3cd;
               border-left: 5px solid #ffc107;
               padding: 15px;
               font-weight: bold;
           }
   '@

       New-HTMLTab -Name "Audit" {
           New-HTMLSection -HeaderText "Notifications" {
               New-HTMLPanel {
                   New-HTMLText -Text "<div class='custom-highlight'>Warning: 2 backup targets are approaching capacity.</div>"
               }
           }
       }
   }


.. _chapter-09-selected-tab-example:

Example: Making the Selected Tab Stand Out
------------------------------------------

We've already seen how to use ``-HeaderBackGroundColor`` and ``-HeaderTextColor`` to style section headers.
However, the default
``New-HTMLTab`` does not provide a built-in option for a 3D selected state. A simple and reusable
alternative is to inject CSS with `Add-HTMLStyle <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/Add-HTMLStyle.md>`_
and style the active tab inside ``.tabsWrapper``:

.. literalinclude:: sources/chapter-09-tabs-3d.ps1
   :language: powershell


.. note::

   Even if the CSS is added to the report once, these selectors style every tab in the report, including tabs defined
   later in the script. There is no need to repeat the styling for each ``New-HTMLTab``.


The inactive tabs have a light-gray face, while the selected tab uses a stronger blue face, dark label, inset lower edge,
rounded corners, and layered shadows to emphasize its raised appearance.

.. figure:: images/chapter-06-tabs-3d.png
   :alt: Rendered 3D Tab Example
   :align: center

   A report organized with 3D tabbed navigation.


Compare this to the simpler tab example in Chapter 6, which uses only ``-HeaderBackGroundColor`` and ``-HeaderTextColor`` to style the selected tab.
It's a good example of how custom CSS can be used to enhance the visual hierarchy and user experience of your reports.


Icon Integration & Typography (``New-HTMLFontIcon``)
=====================================================

PSWriteHTML natively integrates `FontAwesome <https://fontawesome.com/>`_ icons in supported components, including tabs. Other layout
elements can include an icon with ``New-HTMLFontIcon`` where appropriate. FontAwesome provides icons, not a general-purpose typography
provider; custom fonts should be configured with CSS or component font parameters.

Using FontAwesome Icons
-----------------------

Supported components expose dedicated icon parameters. The icon names below link to the corresponding
`Font Awesome icon gallery <https://fontawesome.com/icons>`_ so you can browse and preview the available icons before using them:

* **``-IconSolid``:** Solid-style icons (e.g., ``"server"``, ``"shield-alt"``, ``"database"``).
* **``-IconRegular``:** Outline-style icons (e.g., ``"file-alt"``, ``"clock"``).
* **``-IconBrands``:** Brand logos (e.g., ``"windows"``, ``"linux"``, ``"aws"``, ``"github"``).

Inline Icon Example
-------------------

.. code-block:: powershell

   New-HTMLTab -Name "Cloud Infrastructure" -IconBrands "aws" {
       New-HTMLSection -HeaderText "EC2 Instances" {
           New-HTMLPanel {
               New-HTMLFontIcon -IconSolid "server"
               New-HTMLText -Text "Region: us-east-1"
               New-HTMLText -Text "Active instance nodes in availability zone A."
           }
       }
   }


Controlling Layout Density with ``-Density``
-----------------------------------------------------

To handle responsive grid layouts without manually computing pixel widths or complex CSS flexbox rules, use the ``-Density`` parameter
on ``New-HTMLSection`` or ``New-HTMLPanel``. This automatically enables responsive wrapping and adjusts card/element margins:

* **``Spacious``:** Generous padding and whitespace; ideal for high-level executive summaries.
* **``Comfortable``:** Balanced spacing suited for standard multi-card layouts.
* **``Compact``:** Reduced margins for viewing dense telemetry datasets.
* **``Dense`` / ``VeryDense``:** Tight alignment maximizing screen real estate for NOC display walls.

.. code-block:: powershell

   New-HTMLSection -HeaderText "NOC Operations Grid" -Wrap wrap -Density VeryDense {
       # InfoCards or panels rendered here auto-wrap tightly to fit dense monitor setups
       foreach ($Metric in $NocMetrics) {
           New-HTMLInfoCard -Title $Metric.Name -Number $Metric.Value -Icon "server"
       }
   }



Inserting a company logo
=========================

To place a company logo at the far left of a tab label or navigation item, add a scoped CSS rule to the document and use the logo URL as the
``background-image`` of a ``::before`` pseudo-element. This keeps the logo aligned with the label while preserving any existing icon or text.
The complete example below demonstrates this technique with an external image URL.


Building Dark Mode & Corporate Theme Templates
==============================================

To enforce consistent corporate branding across all enterprise reports, wrap your standard ``New-HTML`` configuration into reusable PowerShell
helper functions or script execution templates.

Enterprise Dark Theme Template
------------------------------

The following complete script demonstrates how to combine custom CSS, section header colors, and FontAwesome icons into a cohesive dark-mode
dashboard:



.. literalinclude:: sources/chapter-09-dark.ps1
   :language: powershell

This is the result:

.. figure:: images/chapter-09-dark.png
   :alt: Rendered Dark Mode Example
   :align: center

   A dark-themed PSWriteHTML dashboard with custom colors and styles.

Additional CSS and Style Helpers
================================

`ConvertTo-CascadingStyleSheets <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/ConvertTo-CascadingStyleSheets.md>`_
converts a hashtable of CSS properties into stylesheet declarations.
This is useful when styles are assembled dynamically in PowerShell.

Component Style Objects
-----------------------

Use `New-HTMLCarouselStyle <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLCarouselStyle.md>`_,
`New-HTMLPanelStyle <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLPanelStyle.md>`_,
`New-HTMLSectionStyle <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSectionStyle.md>`_,
`New-HTMLTabStyle <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLTabStyle.md>`_, and
`New-HTMLTableStyle <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLTableStyle.md>`_ to create style
configuration objects for individual components.

`New-HTMLSpanStyle <https://github.com/EvotecIT/PSWriteHTML/blob/master/Docs/New-HTMLSpanStyle.md>`_ provides the same
style-object approach for inline ``<span>`` elements.

Styling Best Practices
======================

1. **Use ``!important`` flags for CSS Overrides:** PSWriteHTML loads third-party framework CSS (Bootstrap/DataTables). When writing custom CSS
   to override default component colors, add ``!important`` to ensure your rules take precedence.
2. **Prefer Hex Codes over Named Colors:** Use explicit 6-digit hex color codes (e.g., ``#1A365D``) rather than named colors
   (``blue``, ``navy``) to guarantee uniform rendering across different web browsers.
3. **Keep Inline HTML Minimal:** Use PowerShell DSL parameters (like ``New-HTMLTableCondition`` or section ``-HeaderBackGroundColor``) whenever
   possible rather than embedding raw HTML tags directly inside string parameters.

----

**Next Chapter:** :doc:`Chapter 10: Automated Reporting and Email Integration <chapter-10>`
