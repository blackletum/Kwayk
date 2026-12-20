# SPDX-License-Identifier: GPL-3.0-or-later

import argparse
import glob
import os
import re
import subprocess
from xml.sax.saxutils import escape


def collect(entries):
    resources = {}
    for prefix, given in entries:
        files = resources.setdefault(prefix, {})
        path = os.path.abspath(given)
        if os.path.isfile(path):
            name = os.path.basename(path)
            files[name] = path
            continue
        if not os.path.isdir(path):
            continue
        for folder, _, names in os.walk(path):
            for name in names:
                if name == 'CMakeLists.txt':
                    continue
                file = os.path.join(folder, name)
                relative = os.path.relpath(file, path)
                alias = relative.replace(os.sep, '/')
                files[alias] = file
    return resources


def make_qrc(resources):
    lines = ['<!DOCTYPE RCC>', '<RCC version="1.0">']
    for prefix in sorted(resources):
        files = resources[prefix]
        lines.append('<qresource prefix="%s">' % prefix)
        for alias in sorted(files):
            name = escape(alias, {'"': '&quot;'})
            path = escape(files[alias])
            lines.append('<file alias="%s">%s</file>' % (name, path))
        lines.append('</qresource>')
    lines.append('</RCC>')
    return '\n'.join(lines) + '\n'


def module_files(module_qrcs):
    files = []
    for qrc in module_qrcs:
        files.append(qrc)
        with open(qrc, encoding='utf-8') as f:
            text = f.read()
        files.extend(re.findall(r'<file[^>]*>([^<]+)</file>', text))
    return files


def up_to_date(output, qrc, text, resources, module_qrcs):
    if not os.path.isfile(output) or not os.path.isfile(qrc):
        return False
    with open(qrc, encoding='utf-8') as f:
        old = f.read()
    if old != text:
        return False
    built = os.path.getmtime(output)
    if any(os.path.getmtime(path) > built for path in module_files(module_qrcs)):
        return False
    for files in resources.values():
        if any(os.path.getmtime(path) > built for path in files.values()):
            return False
    return True


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--rcc', required=True)
    parser.add_argument('--qrc', required=True)
    parser.add_argument('--output', required=True)
    parser.add_argument('--module', required=True)
    parser.add_argument('--add', nargs=2, action='append', required=True, metavar=('PREFIX', 'PATH'))
    args = parser.parse_args()

    resources = collect(args.add)
    text = make_qrc(resources)
    module_qrcs = sorted(glob.glob(os.path.join(args.module, '*.qrc')))
    if not module_qrcs:
        raise SystemExit('%s: no module resources' % args.module)
    if up_to_date(args.output, args.qrc, text, resources, module_qrcs):
        print('%s is up to date' % args.output)
        return

    output_dir = os.path.dirname(args.output)
    os.makedirs(output_dir, exist_ok=True)
    with open(args.qrc, 'w', encoding='utf-8') as f:
        f.write(text)
    command = [args.rcc, '--binary', '--no-compress', '-o', args.output, args.qrc] + module_qrcs
    subprocess.run(command, check=True)
    print('%s: %d module resources' % (args.output, len(module_qrcs)))


main()
