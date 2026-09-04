#! /usr/bin/env python

import os
import subprocess

def get_email():
    file = os.environ["EMAIL_FILE"]
    with open(file) as f:
        return f.read().strip()

def get_passwd():
    file = os.environ["EMAIL_PASSWD_FILE"]
    return subprocess.check_output(
            ['gpg', '--batch', '-q', '--for-your-eyes-only', '--no-tty', '-d', file]
    ).decode('utf-8').strip()
