//
//  SplashView.swift
//  Goat
//
//  Created by Guilherme Alves de Souza on 08/12/26.
//

import SwiftUI
import AVFoundation

// Tela de splash: toca o vídeo do logo uma vez e avisa quando termina
struct SplashView: View {
    @Environment(\.colorScheme) private var colorScheme
    var onFinish: () -> Void

    // Escolhe o vídeo de acordo com o modo claro/escuro
    private var videoName: String {
        colorScheme == .dark ? "goat_modo_escuro" : "goat_modo_claro"
    }

    var body: some View {
        ZStack {
            Color("SplashScreen").ignoresSafeArea()

            SplashVideoPlayer(videoName: videoName, onFinish: onFinish)
                .id(videoName)
                .aspectRatio(4096.0 / 1028.0, contentMode: .fit)
                .frame(maxWidth: 700)
                .padding(.horizontal, 24)
        }
    }
}

/// Ponte entre UIKit (AVPlayerLayer) e SwiftUI
struct SplashVideoPlayer: UIViewRepresentable {
    let videoName: String
    let onFinish: () -> Void

    func makeCoordinator() -> Coordinator { Coordinator(onFinish: onFinish) }

    func makeUIView(context: Context) -> PlayerUIView {
        let view = PlayerUIView()

        /// Se o vídeo não for encontrado, pula a splash para o app não travar
        guard let url = Bundle.main.url(forResource: videoName, withExtension: "mp4") else {
            DispatchQueue.main.async { onFinish() }
            return view
        }

        let item = AVPlayerItem(url: url)
        let player = AVPlayer(playerItem: item)
        player.isMuted = true
        view.playerLayer.player = player
        view.playerLayer.videoGravity = .resizeAspect

        context.coordinator.observe(item)
        player.play()
        return view
    }

    func updateUIView(_ uiView: PlayerUIView, context: Context) {}

    // Escuta o fim do vídeo e chama onFinish
    final class Coordinator {
        let onFinish: () -> Void
        private var observer: NSObjectProtocol?

        init(onFinish: @escaping () -> Void) { self.onFinish = onFinish }

        func observe(_ item: AVPlayerItem) {
            observer = NotificationCenter.default.addObserver(
                forName: .AVPlayerItemDidPlayToEndTime,
                object: item,
                queue: .main
            ) { [weak self] _ in self?.onFinish() }
        }

        deinit {
            if let observer { NotificationCenter.default.removeObserver(observer) }
        }
    }
}

// UIView cuja camada é um AVPlayerLayer (mostra o vídeo sem controles)
final class PlayerUIView: UIView {
    override class var layerClass: AnyClass { AVPlayerLayer.self }
    var playerLayer: AVPlayerLayer { layer as! AVPlayerLayer }
}
