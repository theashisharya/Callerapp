import SwiftUI
import AVFoundation

struct CallScreenView: View {
    @EnvironmentObject var callManager: CallManager
    @Environment(\.dismiss) private var dismiss

    @State private var callDuration: Int = 0
    @State private var timer: Timer? = nil

    var body: some View {
        VStack(spacing: 16) {
            // Header (name/number/timer)
            if let call = callManager.activeCall {
                VStack(spacing: 6) {
                    Text(call.contact.name).font(.system(size: 34, weight: .bold))
                    Text(call.contact.phoneNumber).foregroundColor(.gray)
                    Text(callDuration == 0 ? "Calling…" : formatTime(callDuration))
                        .foregroundColor(.gray)
                }
                .padding(.top, 40)
            }

            Spacer()

            // Row 1: Mute • Keypad • Speaker
            HStack(spacing: 28) {
                toggleButton(
                    isOn: callManager.isMuted,
                    iconOn: "mic.slash.fill",
                    iconOff: "mic.fill",
                    label: "Mute",
                    onToggle: { callManager.isMuted.toggle() }
                )

                actionButton(icon: "circle.grid.3x3.fill", label: "Keypad") {
                    callManager.showKeypad = true
                }

                toggleButton(
                    isOn: callManager.isSpeakerOn,
                    iconOn: "speaker.wave.3.fill",
                    iconOff: "speaker.wave.2.fill",
                    label: "Speaker",
                    onToggle: {
                        callManager.isSpeakerOn.toggle()
                        setAudioCategory(speaker: callManager.isSpeakerOn)
                    }
                )
            }

            // Row 2: Add Call • Video • Hold
            HStack(spacing: 28) {
                actionButton(icon: "person.badge.plus", label: "Add Call") {
                    // stub – hook later
                    simpleHaptic()
                }

                toggleButton(
                    isOn: callManager.isVideoOn,
                    iconOn: "video.fill",
                    iconOff: "video",
                    label: "Video",
                    onToggle: { callManager.isVideoOn.toggle() }
                )

                toggleButton(
                    isOn: callManager.isOnHold,
                    iconOn: "pause.circle.fill",
                    iconOff: "pause.circle",
                    label: "Hold",
                    onToggle: { callManager.isOnHold.toggle() }
                )
            }
            .padding(.bottom, 24)

            // End Call
            Button(action: endCall) {
                Circle()
                    .fill(Color.red)
                    .frame(width: 88, height: 88)
                    .overlay(Image(systemName: "phone.down.fill").font(.title).foregroundColor(.white))
            }
            .padding(.bottom, 40)
        }
        .sheet(isPresented: $callManager.showKeypad) {
            KeypadSheet()
                .environmentObject(callManager)
        }
        .onAppear { startTimer() }
        .onDisappear { timer?.invalidate() }
        .navigationBarBackButtonHidden(true)
    }

    // MARK: UI Pieces

    private func toggleButton(isOn: Bool, iconOn: String, iconOff: String, label: String, onToggle: @escaping () -> Void) -> some View {
        Button(action: {
            onToggle()
            simpleHaptic()
        }) {
            VStack(spacing: 6) {
                Circle()
                    .fill(isOn ? Color.blue : Color.gray.opacity(0.2))
                    .frame(width: 72, height: 72)
                    .overlay(
                        Image(systemName: isOn ? iconOn : iconOff)
                            .font(.title2)
                            .foregroundColor(isOn ? .white : .primary)
                    )
                Text(label).font(.footnote).foregroundColor(.secondary)
            }
        }
    }

    private func actionButton(icon: String, label: String, action: @escaping () -> Void) -> some View {
        Button(action: {
            action()
            simpleHaptic()
        }) {
            VStack(spacing: 6) {
                Circle()
                    .fill(Color.gray.opacity(0.2))
                    .frame(width: 72, height: 72)
                    .overlay(Image(systemName: icon).font(.title2).foregroundColor(.primary))
                Text(label).font(.footnote).foregroundColor(.secondary)
            }
        }
    }

    // MARK: Call control

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            guard !callManager.isOnHold else { return } // timer freezes on hold
            callDuration += 1
        }
    }

    private func endCall() {
        callManager.endCall()           // logs to Recents
        timer?.invalidate()
        dismiss()                       // back to dialer
    }

    private func formatTime(_ s: Int) -> String {
        let m = s / 60, sec = s % 60
        return String(format: "%02d:%02d", m, sec)
    }

    // MARK: Feedback & audio

    private func simpleHaptic() {
        let gen = UIImpactFeedbackGenerator(style: .light)
        gen.impactOccurred()
    }

    private func setAudioCategory(speaker: Bool) {
        // lightweight simulation only
        try? AVAudioSession.sharedInstance().setCategory(.playAndRecord, options: speaker ? [.defaultToSpeaker] : [])
        try? AVAudioSession.sharedInstance().setActive(true)
    }
}
