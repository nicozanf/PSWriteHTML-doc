New-HTML -Title "Infrastructure Status" -FilePath "MultiTab.html" -Show {
    Add-HTMLStyle -Placement Header -Content @'
        .tabsWrapper [data-tabs="true"] {
            padding: 12px 12px 0 !important;
        }

        .tabsWrapper [data-tabs="true"] > div:not(.active) {
            background: #e9ecef !important;
            border-radius: 10px !important;
            color: #495057 !important;
        }

        .tabsWrapper [data-tabs="true"] > .active {
            background: linear-gradient(135deg, #d9eaff, #6eaef8) !important;
            border: 1px solid #0b5ed7 !important;
            border-radius: 14px !important;
            box-shadow:
                inset 0 -5px 0 #063574,
                0 8px 12px rgba(0, 0, 0, 0.25) !important;
            color: #052c65 !important;
            font-weight: bold !important;
            transform: translateY(-8px) scaleY(1.05);
        }
'@

    # Tab 1: Server Health with FontAwesome Icon
    New-HTMLTab -Name "Servers" -IconSolid "server" {
        New-HTMLSection -HeaderText "Active Nodes" {
            New-HTMLPanel {
                New-HTMLText -Text "Server details go here."
            }
        }
    }

    # Tab 2: Security Alerts with a Red Warning Badge
    New-HTMLTab -Name "Alerts" -IconSolid "exclamation-triangle" -IconColor "Red" {
        New-HTMLSection -HeaderText "Unresolved Incident Reports" {
            New-HTMLPanel {
                New-HTMLText -Text "Security incident details go here."
            }
        }
    }
}
