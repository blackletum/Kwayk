# SPDX-License-Identifier: GPL-3.0-or-later

import argparse
import glob
import os
import re
import shutil
import subprocess

REFERENCE_RE = re.compile(r'"((?:meshes|maps|animations)/[^"]+)"')
ANIMATION_RE = re.compile(r'_\d+\.qad$')


def references(qml_dir):
    found = set()
    for qml in glob.glob(os.path.join(qml_dir, '*.qml')):
        with open(qml, encoding='utf-8') as f:
            text = f.read()
        found.update(REFERENCE_RE.findall(text))
    return found


def convert(converter, sources, work):
    folders = {}
    for source in sources:
        folder = os.path.dirname(os.path.abspath(source))
        folders.setdefault(folder, []).append(os.path.basename(source))
    for folder, names in folders.items():
        subprocess.run([converter, '-o', work] + names, cwd=folder, check=True, stdout=subprocess.DEVNULL)


def import_models(balsam, balsam_args, models, output):
    for gltf in models:
        folder = os.path.dirname(gltf)
        name = os.path.basename(gltf)
        command = [balsam] + balsam_args + ['-o', output, name]
        subprocess.run(command, cwd=folder, check=True, stdout=subprocess.DEVNULL)


def images(work):
    files = {}
    for image in glob.glob(os.path.join(work, '**', '*.png'), recursive=True):
        files[os.path.basename(image)] = image
    return files


def mesh_files(work, meshes):
    files = {}
    for folder, _, names in os.walk(meshes):
        for name in names:
            path = os.path.join(folder, name)
            relative = os.path.relpath(path, meshes)
            files[relative.replace(os.sep, '/')] = path
    for name, image in images(work).items():
        files['maps/' + name] = image
    return files


def select(files, wanted, everything, keep):
    animations = {ANIMATION_RE.sub('', name) for name in wanted if name.startswith('animations/')}
    chosen = {}
    for name, path in files.items():
        if name.startswith('animations/'):
            if ANIMATION_RE.sub('', name) in animations:
                chosen[name] = path
        elif name.startswith('meshes/') or name.startswith('maps/'):
            if everything or name in wanted or name in keep:
                chosen[name] = path
    return chosen


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--converter', required=True)
    parser.add_argument('--balsam', required=True)
    parser.add_argument('--balsam-args', default='')
    parser.add_argument('--qml', required=True)
    parser.add_argument('--work', required=True)
    parser.add_argument('--output', required=True)
    parser.add_argument('--everything', action='store_true')
    parser.add_argument('--keep', action='append', default=[])
    parser.add_argument('sources', nargs='+')
    args = parser.parse_args()

    converted = os.path.join(args.work, 'converted')
    meshes = os.path.join(args.work, 'meshes')
    shutil.rmtree(args.work, ignore_errors=True)
    os.makedirs(converted)
    convert(args.converter, args.sources, converted)

    models = sorted(glob.glob(os.path.join(converted, '**', '*.gltf'), recursive=True))
    if models:
        balsam_args = args.balsam_args.split()
        import_models(args.balsam, balsam_args, models, meshes)
        produced = mesh_files(converted, meshes)
        wanted = references(args.qml)
        missing = sorted(name for name in wanted if name not in produced)
        if missing:
            raise SystemExit('%s: not produced: %s' % (args.output, ', '.join(missing)))
        files = select(produced, wanted, args.everything, set(args.keep))
    else:
        files = images(converted)

    shutil.rmtree(args.output, ignore_errors=True)
    for name, path in files.items():
        target = os.path.join(args.output, name)
        os.makedirs(os.path.dirname(target), exist_ok=True)
        shutil.copyfile(path, target)
    shutil.rmtree(args.work)
    print('%s: %d files' % (args.output, len(files)))


main()
