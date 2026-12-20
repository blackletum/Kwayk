// Adapted from Xash3D FWGS, original code Copyright (C) 2009 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.Particles3D

import Kwayk.Mods.HL

import "js/contents.js" as Contents

// Adapted from xash3d-fwgs (GPLv3): engine/client/cl_tent.c and cl_efx.c, R_SparkEffect and R_SparkStreaks.
ParticleSystem3D {
    readonly property var palette: [
        "#000000", "#0f0f0f", "#1f1f1f", "#2f2f2f", "#3f3f3f", "#4b4b4b", "#5b5b5b", "#6b6b6b",
        "#7b7b7b", "#8b8b8b", "#9b9b9b", "#ababab", "#bbbbbb", "#cbcbcb", "#dbdbdb", "#ebebeb",
        "#0f0b07", "#170f0b", "#1f170b", "#271b0f", "#2f2313", "#372b17", "#3f2f17", "#4b371b",
        "#533b1b", "#5b431f", "#634b1f", "#6b531f", "#73571f", "#7b5f23", "#836723", "#8f6f23",
        "#0b0b0f", "#13131b", "#1b1b27", "#272733", "#2f2f3f", "#37374b", "#3f3f57", "#474767",
        "#4f4f73", "#5b5b7f", "#63638b", "#6b6b97", "#7373a3", "#7b7baf", "#8383bb", "#8b8bcb",
        "#000000", "#070700", "#0b0b00", "#131300", "#1b1b00", "#232300", "#2b2b07", "#2f2f07",
        "#373707", "#3f3f07", "#474707", "#4b4b0b", "#53530b", "#5b5b0b", "#63630b", "#6b6b0f",
        "#070000", "#0f0000", "#170000", "#1f0000", "#270000", "#2f0000", "#370000", "#3f0000",
        "#470000", "#4f0000", "#570000", "#5f0000", "#670000", "#6f0000", "#770000", "#7f0000",
        "#131300", "#1b1b00", "#232300", "#2f2b00", "#372f00", "#433700", "#4b3b07", "#574307",
        "#5f4707", "#6b4b0b", "#77530f", "#835713", "#8b5b13", "#975f1b", "#a3631f", "#af6723",
        "#231307", "#2f170b", "#3b1f0f", "#4b2313", "#572b17", "#632f1f", "#733723", "#7f3b2b",
        "#8f4333", "#9f4f33", "#af632f", "#bf772f", "#cf8f2b", "#dfab27", "#efcb1f", "#fff31b",
        "#0b0700", "#1b1300", "#2b230f", "#372b13", "#47331b", "#533723", "#633f2b", "#6f4733",
        "#7f533f", "#8b5f47", "#9b6b53", "#a77b5f", "#b7876b", "#c3937b", "#d3a38b", "#e3b397",
        "#ab8ba3", "#9f7f97", "#937387", "#8b677b", "#7f5b6f", "#775363", "#6b4b57", "#5f3f4b",
        "#573743", "#4b2f37", "#43272f", "#371f23", "#2b171b", "#231313", "#170b0b", "#0f0707",
        "#bb739f", "#af6b8f", "#a35f83", "#975777", "#8b4f6b", "#7f4b5f", "#734353", "#6b3b4b",
        "#5f333f", "#532b37", "#47232b", "#3b1f23", "#2f171b", "#231313", "#170b0b", "#0f0707",
        "#dbc3bb", "#cbb3a7", "#bfa39b", "#af978b", "#a3877b", "#977b6f", "#876f5f", "#7b6353",
        "#6b5747", "#5f4b3b", "#533f33", "#433327", "#372b1f", "#271f17", "#1b130f", "#0f0b07",
        "#6f837b", "#677b6f", "#5f7367", "#576b5f", "#4f6357", "#475b4f", "#3f5347", "#374b3f",
        "#2f4337", "#2b3b2f", "#233327", "#1f2b1f", "#172317", "#0f1b13", "#0b130b", "#070b07",
        "#fff31b", "#efdf17", "#dbcb13", "#cbb70f", "#bba70f", "#ab970b", "#9b8307", "#8b7307",
        "#7b6307", "#6b5300", "#5b4700", "#4b3700", "#3b2b00", "#2b1f00", "#1b0f00", "#0b0700",
        "#0000ff", "#0b0bef", "#1313df", "#1b1bcf", "#2323bf", "#2b2baf", "#2f2f9f", "#2f2f8f",
        "#2f2f7f", "#2f2f6f", "#2f2f5f", "#2b2b4f", "#23233f", "#1b1b2f", "#13131f", "#0b0b0f",
        "#2b0000", "#3b0000", "#4b0700", "#5f0700", "#6f0f00", "#7f1707", "#931f07", "#a3270b",
        "#b7330f", "#c34b1b", "#cf632b", "#db7f3b", "#e3974f", "#e7ab5f", "#efbf77", "#f7d38b",
        "#a77b3b", "#b79b37", "#c7c337", "#e7e357", "#00ff00", "#abe7ff", "#d7ffff", "#670000",
        "#8b0000", "#b30000", "#d70000", "#ff0000", "#fff393", "#fff7c7", "#ffffff", "#9f5b53"
    ]

    running: false
    time: main.time * 1000

    // points until LineParticle3D is fixed in Qt
    SpriteParticle3D {
        id: sparkParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/dot.png")
        }
        billboard: true
        hasTransparency: true
        maxAmount: 512
        particleScale: 1
        color: "#ffa711"
        blendMode: SpriteParticle3D.Screen
        fadeOutEffect: Particle3D.FadeOpacity
    }

    SpriteParticle3D {
        id: ricochetParticle
        hasTransparency: true
        maxAmount: 128
        particleScale: 1
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/richo1.png")
        }
        billboard: true
        blendMode: SpriteParticle3D.Screen
    }

    SpriteParticle3D {
        id: bubbleParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/bubble.png")
        }
        billboard: true
        hasTransparency: true
        maxAmount: 512
        particleScale: 1
    }

    ParticleEmitter3D {
        id: bubbleEmitter
        particle: bubbleParticle
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            normalized: false
        }
    }

    ModelParticle3D {
        id: funnelParticle
        delegate: Component {
            Model {
                source: "#Rectangle"
                scale: Qt.vector3d(0.01, 0.01, 0.01)
                castsShadows: false
                receivesShadows: false
                materials: ParticleMaterial {}
            }
        }
        color: "#00ff00"
        maxAmount: 512
    }

    SpriteParticle3D {
        id: funnelFlareParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/flare6.png")
        }
        spriteSequence: SpriteSequence3D {
            frameCount: 20
            animationDirection: SpriteSequence3D.SingleFrame
            randomStart: true
        }
        billboard: true
        blendMode: SpriteParticle3D.Screen
        color: "#c8ffffff"
        hasTransparency: true
        maxAmount: 512
        particleScale: 1
        fadeOutEffect: Particle3D.FadeOpacity
        fadeOutDuration: 500
    }

    ParticleEmitter3D {
        id: funnelEmitter
        particle: funnelParticle
        particleScale: 0.02
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            normalized: false
        }
    }

    ParticleEmitter3D {
        id: funnelFlareEmitter
        particle: funnelFlareParticle
        particleScale: 0.64
        particleRotationVariation: Qt.vector3d(0, 0, 180)
        particleRotationVelocityVariation: Qt.vector3d(0, 0, 100)
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            normalized: false
        }
    }

    ParticleEmitter3D {
        id: sparkEmitter
        particle: sparkParticle
        particleScale: 0.02
        lifeSpan: 300
        lifeSpanVariation: 200
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            directionVariation: Qt.vector3d(2, 2, 2)
        }
    }

    ParticleEmitter3D {
        id: ricochetEmitter
        particle: ricochetParticle
        particleScale: 0.24
        particleScaleVariation: 0.08
        particleRotationVariation: Qt.vector3d(0, 0, 180)
        lifeSpan: 225
    }

    SpriteParticle3D {
        id: streakParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/dot.png")
        }
        billboard: true
        hasTransparency: true
        maxAmount: 200
        particleScale: 1
        color: "#ffa711"
        blendMode: SpriteParticle3D.Screen
        fadeOutEffect: Particle3D.FadeOpacity
        fadeOutDuration: 500
    }

    ModelParticle3D {
        id: dustParticle
        delegate: Component {
            Model {
                source: "#Rectangle"
                scale: Qt.vector3d(0.01, 0.01, 0.01)
                castsShadows: false
                receivesShadows: false
                materials: ParticleMaterial {}
            }
        }
        maxAmount: 800
    }

    ParticleEmitter3D {
        id: streakEmitter
        particle: streakParticle
        particleScale: 0.02
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            normalized: false
        }
    }

    ParticleEmitter3D {
        id: dustEmitter
        particle: dustParticle
        particleScale: 0.02
        lifeSpan: 500
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            normalized: false
        }
    }

    Gravity3D {
        direction: Qt.vector3d(0, -1, 0)
        magnitude: vars.sv_gravity.value / 100
        particles: [sparkParticle, streakParticle, dustParticle]
    }

    SpriteParticle3D {
        id: fireballParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/zerogxplode.png")
        }
        spriteSequence: SpriteSequence3D {
            frameCount: 15
            interpolate: true
        }
        billboard: true
        blendMode: SpriteParticle3D.Screen
        color: Qt.rgba(1, 1, 1, 180 / 255)
        hasTransparency: true
        maxAmount: 32
        particleScale: 1
        fadeInDuration: 0
        fadeOutDuration: 0
    }

    ParticleEmitter3D {
        id: fireballEmitter
        particle: fireballParticle
        lifeSpan: 1000
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0.08, 0)
            normalized: false
        }
    }

    SpriteParticle3D {
        id: bigFireballParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/fexplo.png")
        }
        spriteSequence: SpriteSequence3D {
            frameCount: 30
            interpolate: true
        }
        billboard: true
        blendMode: SpriteParticle3D.Screen
        hasTransparency: true
        maxAmount: 4
        particleScale: 1
        fadeInDuration: 0
        fadeOutDuration: 0
    }

    ParticleEmitter3D {
        id: bigFireballEmitter
        particle: bigFireballParticle
        lifeSpan: 3000
    }

    SpriteParticle3D {
        id: waterFireballParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/WXplo1.png")
        }
        spriteSequence: SpriteSequence3D {
            frameCount: 15
            interpolate: true
        }
        billboard: true
        blendMode: SpriteParticle3D.Screen
        color: Qt.rgba(1, 1, 1, 180 / 255)
        hasTransparency: true
        maxAmount: 32
        particleScale: 1
        fadeInDuration: 0
        fadeOutDuration: 0
    }

    ParticleEmitter3D {
        id: waterFireballEmitter
        particle: waterFireballParticle
        lifeSpan: 1000
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0.08, 0)
            normalized: false
        }
    }

    SpriteParticle3D {
        id: smokeParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/steam1.png")
        }
        spriteSequence: SpriteSequence3D {
            frameCount: 16
            interpolate: false
        }
        billboard: true
        hasTransparency: true
        maxAmount: 32
        particleScale: 1
        fadeInDuration: 0
        fadeOutDuration: 0
    }

    ParticleEmitter3D {
        id: smokeEmitter
        particle: smokeParticle
        lifeSpan: 16 / 12 * 1000
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0.3, 0)
            normalized: false
        }
    }

    SpriteParticle3D {
        id: stompFlameParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/gargeye1.png")
        }
        billboard: true
        blendMode: SpriteParticle3D.Screen
        hasTransparency: true
        maxAmount: 256
        particleScale: 1
        fadeInDuration: 0
        fadeOutEffect: Particle3D.FadeOpacity
        fadeOutDuration: 300
    }

    ParticleEmitter3D {
        id: stompFlameEmitter
        particle: stompFlameParticle
        particleScale: 0.32
        lifeSpan: 300
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 1.75, 0)
            directionVariation: Qt.vector3d(2, 0, 2)
            normalized: false
        }
    }

    ModelParticle3D {
        id: emberParticle
        delegate: Component {
            Model {
                source: "#Rectangle"
                scale: Qt.vector3d(0.01, 0.01, 0.01)
                castsShadows: false
                receivesShadows: false
                materials: FlickerParticleMaterial {}
            }
        }
        maxAmount: 300
        fadeInDuration: 0
        fadeOutEffect: Particle3D.FadeOpacity
        fadeOutDuration: 62
    }

    ParticleEmitter3D {
        id: emberEmitter
        particle: emberParticle
        particleScale: 0.02
        particleRotation: Qt.vector3d(0, 0, 20)
        particleRotationVelocity: Qt.vector3d(0, 0, 400)
        lifeSpan: 2000
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 1.115, 0)
            directionVariation: Qt.vector3d(0.32, 0.315, 0.32)
        }
    }

    Gravity3D {
        direction: Qt.vector3d(0, -1, 0)
        magnitude: vars.sv_gravity.value / 100 * 0.25
        particles: [emberParticle]
    }

    SpriteParticle3D {
        id: showerParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/dot.png")
        }
        color: "#00000000"
        hasTransparency: true
        maxAmount: 64
        particleScale: 1
    }

    ParticleEmitter3D {
        id: showerEmitter
        particle: showerParticle
        particleScale: 0.01
        lifeSpan: 1000
        lifeSpanVariation: 500
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            normalized: false
        }
    }

    TrailEmitter3D {
        follow: showerParticle
        particle: ricochetParticle
        emitRate: 10
        particleScale: 0.24
        particleScaleVariation: 0.08
        particleRotationVariation: Qt.vector3d(0, 0, 180)
        lifeSpan: 225
    }

    TrailEmitter3D {
        follow: showerParticle
        particle: sparkParticle
        emitRate: 80
        particleScale: 0.02
        lifeSpan: 300
        lifeSpanVariation: 200
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            directionVariation: Qt.vector3d(2, 2, 2)
        }
    }

    Gravity3D {
        direction: Qt.vector3d(0, -1, 0)
        magnitude: vars.sv_gravity.value / 100 * 0.5
        particles: [showerParticle]
    }

    SpriteParticle3D {
        id: bloodSprayParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/bloodspray.png")
        }
        spriteSequence: SpriteSequence3D {
            frameCount: 10
            interpolate: false
        }
        billboard: true
        hasTransparency: true
        maxAmount: 32
        particleScale: 1
        fadeInDuration: 0
        fadeOutDuration: 0
    }

    ParticleEmitter3D {
        id: bloodSprayEmitter
        particle: bloodSprayParticle
        lifeSpan: 250
        particleRotationVariation: Qt.vector3d(0, 0, 180)
    }

    SpriteParticle3D {
        id: bloodDropParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/blood.png")
        }
        spriteSequence: SpriteSequence3D {
            frameCount: 9
            animationDirection: SpriteSequence3D.SingleFrame
            randomStart: true
        }
        billboard: true
        hasTransparency: true
        maxAmount: 400
        particleScale: 1
        fadeInDuration: 0
    }

    ParticleEmitter3D {
        id: bloodDropEmitter
        particle: bloodDropParticle
        lifeSpan: 2000
        lifeSpanVariation: 1000
        particleRotationVariation: Qt.vector3d(0, 0, 180)
        particleRotationVelocity: Qt.vector3d(0, 0, -255)
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0.315, 0)
            directionVariation: Qt.vector3d(0.96, 0.635, 0.96)
        }
    }

    SpriteParticle3D {
        id: spitParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/tinyspit.png")
        }
        spriteSequence: SpriteSequence3D {
            frameCount: 4
            animationDirection: SpriteSequence3D.SingleFrame
            randomStart: true
        }
        billboard: true
        hasTransparency: true
        maxAmount: 128
        particleScale: 1
        fadeInDuration: 0
        fadeOutDuration: 500
    }

    ParticleEmitter3D {
        id: spitEmitter
        particle: spitParticle
        particleScale: 0.16
        lifeSpan: 850
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            normalized: false
        }
    }

    SpriteParticle3D {
        id: mommaSpoutParticle
        sprite: Texture {
            source: Qt.resolvedUrl("Assets/sprites/mommaspout.png")
        }
        spriteSequence: SpriteSequence3D {
            frameCount: 2
            animationDirection: SpriteSequence3D.SingleFrame
            randomStart: true
        }
        billboard: true
        hasTransparency: true
        maxAmount: 128
        particleScale: 1
        fadeInDuration: 0
        fadeOutDuration: 500
    }

    ParticleEmitter3D {
        id: mommaSpoutEmitter
        particle: mommaSpoutParticle
        particleScale: 0.32
        lifeSpan: 850
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            normalized: false
        }
    }

    Gravity3D {
        direction: Qt.vector3d(0, -1, 0)
        magnitude: vars.sv_gravity.value / 100 * 0.5
        particles: [spitParticle, mommaSpoutParticle]
    }

    ModelParticle3D {
        id: bloodStreamParticle
        delegate: Component {
            Model {
                source: "#Rectangle"
                scale: Qt.vector3d(0.01, 0.01, 0.01)
                castsShadows: false
                receivesShadows: false
                materials: ParticleMaterial {}
            }
        }
        maxAmount: 800
        fadeInDuration: 0
    }

    ModelParticle3D {
        id: bloodSplashParticle
        delegate: Component {
            Model {
                source: "#Rectangle"
                scale: Qt.vector3d(0.01, 0.01, 0.01)
                castsShadows: false
                receivesShadows: false
                materials: ParticleMaterial {}
            }
        }
        maxAmount: 800
        fadeInDuration: 0
    }

    ParticleEmitter3D {
        id: bloodStreamEmitter
        particle: bloodStreamParticle
        particleScale: 0.02
        lifeSpan: 2000
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            normalized: false
        }
    }

    ParticleEmitter3D {
        id: bloodSplashEmitter
        particle: bloodSplashParticle
        particleScale: 0.02
        lifeSpan: 3000
        velocity: VectorDirection3D {
            direction: Qt.vector3d(0, 0, 0)
            normalized: false
        }
    }

    Gravity3D {
        direction: Qt.vector3d(0, -1, 0)
        magnitude: vars.sv_gravity.value / 100 * 0.5
        particles: [bloodDropParticle]
    }

    Gravity3D {
        direction: Qt.vector3d(0, -1, 0)
        magnitude: vars.sv_gravity.value / 100 * 0.4
        particles: [bloodStreamParticle]
    }

    Gravity3D {
        direction: Qt.vector3d(0, -1, 0)
        magnitude: vars.sv_gravity.value / 100 * 0.2
        particles: [bloodSplashParticle]
    }

    function sparkEffect(pos, count = 8) {
        ricochetEmitter.burst(1, 0, pos)
        sparkEmitter.burst(count, 0, pos)
    }

    function explosionScale(magnitude, k) {
        return Math.max(Math.floor((magnitude - 50) * k) / 10, 1)
    }

    function fireball(pos, magnitude, water = false) {
        fireballSprite(pos.plus(Qt.vector3d(0, 0.1, 0)), explosionScale(magnitude, 0.6), water)
    }

    function smoke(pos, magnitude, lift = 0.2) {
        smokeSprite(pos.plus(Qt.vector3d(0, lift, 0)), explosionScale(magnitude, 0.8))
    }

    function fireballSprite(pos, scale, water = false) {
        const emitter = water ? waterFireballEmitter : fireballEmitter
        emitter.particleScale = 0.64 * scale
        emitter.burst(1, 0, pos)
    }

    function smokeSprite(pos, scale) {
        const shade = (20 + Math.floor(Math.random() * 16)) / 255
        smokeParticle.color = Qt.rgba(shade, shade, shade, 1)
        smokeEmitter.particleScale = 0.48 * scale
        smokeEmitter.burst(1, 0, pos)
    }

    function bigFireball(pos, scale) {
        bigFireballEmitter.particleScale = 0.96 * scale
        bigFireballEmitter.burst(1, 0, pos)
    }

    function stompFlames(pos) {
        stompFlameEmitter.burst(2, 0, pos)
    }

    function embers(pos) {
        emberEmitter.burst(15, 0, pos)
    }

    function sparkShowers(pos, normal) {
        const count = Math.floor(Math.random() * 4)
        for (let i = 0; i < count; ++i) {
            let v = normal.times(2 + Math.random()).plus(Qt.vector3d(Math.random() * 2 - 1, 0, Math.random() * 2 - 1))
            v = Qt.vector3d(v.x, v.y + (v.y >= 0 ? 2 : -2), v.z)
            showerEmitter.velocity.direction = v
            showerEmitter.burst(1, 0, pos)
        }
    }

    function randomColor(index, low, high) {
        return palette[index + low + Math.floor(Math.random() * (high - low + 1))]
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/client/cl_tent.c, R_BloodSprite
    function bloodSpray(pos, yellow, size, scale = 1) {
        const index = (yellow ? 195 : 247) + 1 + Math.floor(Math.random() * 3)
        const big = scale > 1

        bloodSprayParticle.color = Qt.alpha(palette[index], 250 / 255)
        bloodSprayEmitter.particleScale = scale * 0.64 * (size / 35 + Math.random() * (size / 25 - size / 35))
        bloodSprayEmitter.lifeSpan = big ? 500 : 250
        bloodSprayEmitter.burst(1, 0, pos.plus(Qt.vector3d(0, 0.02 + Math.random() * 0.02, 0)))

        bloodDropParticle.color = Qt.alpha(palette[index - 1], 250 / 255)
        bloodDropEmitter.particleScale = scale * 0.16 * (size / 25 + Math.random() * (size / 15 - size / 25))
        const drops = size + 2 + Math.floor(Math.random() * 8) + Math.floor(Math.random() * 8)
        bloodDropEmitter.lifeSpan = big ? 3000 : 2000
        bloodDropEmitter.burst(big ? 2 * drops : drops, 0, pos)
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/client/cl_efx.c, R_BloodStream.
    function bloodStream(pos, direction, yellow, speed) {
        const color = yellow ? 195 : 70
        const dir = direction.normalized()

        let arc = 0.05
        let accel = speed
        for (let i = 0; i < 100; ++i) {
            bloodStreamParticle.color = randomColor(color, 0, 9)
            bloodStreamEmitter.velocity.direction = Qt.vector3d(dir.x, dir.y - arc, dir.z).times(accel / 100)
            bloodStreamEmitter.burst(1, 0, pos)
            arc -= 0.005
            accel -= 1
        }

        arc = 0.075
        for (let i = 0; i < Math.floor(speed / 5); ++i) {
            const num = Math.random()
            const scale = num * 1.7 * Math.floor(speed * num) / 100

            bloodSplashParticle.color = randomColor(color, 0, 9)
            bloodSplashEmitter.velocity.direction = Qt.vector3d(dir.x, dir.y - arc, dir.z).times(scale)
            bloodSplashEmitter.burst(1, 0, pos)
            arc -= 0.005

            bloodSplashEmitter.velocity.direction = Qt.vector3d(dir.x, dir.y - arc, dir.z).times(scale)
            for (let j = 0; j < 2; ++j) {
                const offset = (Math.random() * 2 - 1) / 100
                bloodSplashParticle.color = randomColor(color, 0, 9)
                bloodSplashEmitter.burst(1, 0, pos.plus(Qt.vector3d(offset, offset, -offset)))
            }
        }
    }

    function spitSpray(pos, dir, count, speed, spread) {
        spray(spitEmitter, pos, dir, count, speed, spread)
    }

    function mommaSpray(pos, dir, count, speed, spread) {
        spray(mommaSpoutEmitter, pos, dir, count, speed, spread)
    }

    function spray(emitter, pos, dir, count, speed, spread) {
        for (let i = 0; i < count; ++i) {
            const offset = Qt.vector3d((Math.random() * 2 - 1) * spread,
                                       Math.min(Math.random() * 1.5 * spread, 1),
                                       (Math.random() * 2 - 1) * spread)
            emitter.velocity.direction = dir.plus(offset).times(speed * (0.8 + Math.random() * 0.4))
            emitter.burst(1, 0, pos)
        }
    }

    function bulletImpact(pos) {
        for (let i = 0; i < 2; ++i) {
            streakEmitter.velocity.direction = Qt.vector3d(Math.random() * 4 - 2, Math.random() * 4 - 2, Math.random() * 4 - 2)
            streakEmitter.lifeSpan = (0.1 + Math.random() * 0.4) * 1000
            streakEmitter.burst(1, 0, pos)
        }

        const distance = Math.min(view.camera.scenePosition.minus(pos).length(), 10)
        const quantity = Math.max(Math.floor(10 - distance), 1)
        const shades = ["#000000", "#0f0f0f", "#1f1f1f", "#2f2f2f"]
        dustParticle.color = shades[Math.min(Math.floor(0.3 * quantity), 3)]
        for (let i = 0; i < 4 * quantity; ++i) {
            const dir = Qt.vector3d(Math.random() * 2 - 1, Math.random() * 2 - 1, Math.random() * 2 - 1)
            dustEmitter.velocity.direction = dir.times(0.5 + Math.random() * 0.5)
            dustEmitter.burst(1, 0, pos)
        }
    }

    function bubbles(pos, extent, count) {
        for (let i = 0; i < count; ++i) {
            const offset = Qt.vector3d(Math.random() * 2 - 1, Math.random() * 2 - 1, Math.random() * 2 - 1)
            const rise = 0.8 + Math.random() * 0.6
            spawnBubble(pos.plus(offset.times(extent)), Qt.vector3d(0, rise, 0), 2)
        }
    }

    function bubbleTrail(start, end, count) {
        let height = waterHeight(start)
        if (height < 0.08)
            height = waterHeight(end)
        if (height < 0.08)
            return

        for (let i = 0; i < count; ++i)
            spawnBulletBubble(start.plus(end.minus(start).times(Math.random())), height)
    }

    function bulletBubbles(start, end) {
        const path = end.minus(start)
        const count = Math.floor(path.length() / 0.64)
        if (count === 0)
            return
        const step = path.normalized().times(0.64)
        for (let i = 0; i < count; ++i) {
            const from = start.plus(step.times(i))
            if (!Contents.pointContents(from.plus(step.times(0.5))).inWater)
                continue
            const pos = from.plus(step.times(Math.random()))
            const height = waterHeight(pos)
            if (height >= 0.08)
                spawnBulletBubble(pos, height)
        }
    }

    function spawnBulletBubble(pos, height) {
        const rise = (80 + Math.floor(Math.random() * 61)) / 100
        const angle = Math.random() * 2 * Math.PI
        const drift = Qt.vector3d(Math.cos(angle), 0, Math.sin(angle)).times(0.08)
        spawnBubble(pos, drift.plus(Qt.vector3d(0, rise, 0)), height / rise - 0.1)
    }

    function waterHeight(pos) {
        let height = 0
        while (height < 2.56 && Contents.pointContents(pos.plus(Qt.vector3d(0, height + 0.08, 0))).inWater)
            height += 0.08
        return height
    }

    function spawnBubble(pos, velocity, life) {
        bubbleEmitter.particleScale = 0.16 / (2 + Math.random() * 3)
        bubbleEmitter.velocity.direction = velocity
        bubbleEmitter.lifeSpan = life * 1000
        bubbleEmitter.burst(1, 0, pos)
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/client/cl_efx.c and cl_tent.c, R_LargeFunnel and R_FunnelSprite.
    function funnel(org, reverse) {
        funnelGrid(org, reverse, funnelEmitter)
        funnelGrid(org, reverse, funnelFlareEmitter)
    }

    function funnelGrid(org, reverse, emitter) {
        for (let i = -8; i < 8; ++i) {
            for (let j = -8; j < 8; ++j) {
                const dest = Qt.vector3d(org.x + i * 0.32, org.y + 1 + Math.random() * 7, org.z - j * 0.32)
                const from = reverse ? org : dest
                const dir = (reverse ? dest.minus(org) : org.minus(dest))
                const dist = dir.length()
                const speed = Math.max(dest.y / 8, 0.64) + 0.64 + Math.random() * 0.64
                const life = dist / speed

                emitter.velocity.direction = dir.normalized().times(speed)
                emitter.lifeSpan = life * 1000
                emitter.burst(1, 0, from)
            }
        }
    }
}
