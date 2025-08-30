#!/usr/bin/env python3
import sys
import os
import frappe

# Set environment
os.chdir('/workspaces/frappe_codespace/frappe-bench')
sys.path.insert(0, '/workspace/frappe-bench/apps/frappe')

# Import necessary modules
from frappe.installer import _new_site

# Create the site
_new_site(
    site='frappe-dev.local',
    admin_password='admin123',
    db_name='frappe_dev_db',
    mariadb_root_username='root',
    mariadb_root_password='',
    force=True,
    verbose=True
)

print("Site created successfully!")