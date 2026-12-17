import AlarmKit
import BackgroundTasks
import FajrBuddyCore
import Foundation
import Observation

/// The app's state: where you are, how Fajr is worked out, when and how the alarm rings,
/// what turns it off, and keeping AlarmKit's alarms in step with all that.
@MainActor
@Observable
final class AppModel {
    /// The background refresh that tops up the alarms when the app isn't opened.
    static let refreshTaskID = "com.sazen.fajrbuddy.refresh"
    /// Opening the app finds the location again once it's older than this.
    static let locationMaxAge: TimeInterval = 5 * 60
    /// How long after the challenges the app asks whether Fajr was prayed.
    static let checkInDelay: TimeInterval = 20 * 60

    /// The app's model, for the alarm's buttons and notifications, which iOS runs outside any view.
    static var current: AppModel?

    private(set) var place: SavedPlace? {
        didSet {
            preferences.place = place
            scheduleSync()
        }
    }

    var method: FajrMethod {
        didSet {
            preferences.method = method
            scheduleSync()
        }
    }

    /// Minutes after Fajr the alarm rings; negative is before.
    private(set) var offsetMinutes: Int {
        didSet {
            preferences.offsetMinutes = offsetMinutes
            scheduleSync()
        }
    }

    var isAlarmOn: Bool {
        didSet {
            preferences.isAlarmOn = isAlarmOn
            scheduleSync()
        }
    }

    var sound: AlarmSound {
        didSet {
            preferences.sound = sound
            scheduleSync()
        }
    }

    /// The challenges that turn the alarm off; none means Stop is enough.
    private(set) var challenges: [ChallengeKind] {
        didSet {
            preferences.challenges = challenges
            scheduleSync()
        }
    }

    var difficulty: Difficulty {
        didSet { preferences.difficulty = difficulty }
    }

    /// The challenges on screen, if any. Only finishing them (or closing practice) clears it.
    var wakeSession: WakeSession?
    /// The "Did you pray Fajr?" question on screen, if any.
    var checkIn: CheckIn?
    /// Which mornings Fajr was prayed.
    private(set) var fajrLog: FajrLog {
        didSet { preferences.fajrLog = fajrLog }
    }
    private(set) var alarmAuthorization: AlarmManager.AuthorizationState
    private(set) var isLocating = false
    private(set) var now = Date.now
    var errorMessage: LocalizedStringResource?

    private let preferences: Preferences
    private let wakeState: WakeState
    private let scheduler = AlarmScheduler()
    private let locationService = LocationService()
    private let notifier = CheckInNotifier()
    private let alarmKeeper = WakeAlarmKeeper()
    private var syncTask: Task<Void, Never>?
    @ObservationIgnored private var cloudWatch: Task<Void, Never>?

    init(preferences: Preferences = Preferences(), wakeState: WakeState = WakeState()) {
        if DemoMode.isOn {
            DemoMode.seed(preferences, today: LocalDate.today(in: .current, now: .now))
        } else {
            preferences.syncWithCloud()
        }
        self.preferences = preferences
        self.wakeState = wakeState
        place = preferences.place
        method = preferences.method
        offsetMinutes = preferences.offsetMinutes
        isAlarmOn = preferences.isAlarmOn
        sound = preferences.sound
        challenges = preferences.challenges
        difficulty = preferences.difficulty
        fajrLog = preferences.fajrLog
        alarmAuthorization = scheduler.authorization
        Self.current = self
        if DemoMode.isOn {
            openDemoScreen()
        } else {
            watchCloud()
        }
    }

    // MARK: - iCloud

    /// Takes in changes made on another device, or by another FajrBuddy build.
    private func watchCloud() {
        cloudWatch = Task { [weak self] in
            let changes = NotificationCenter.default.notifications(named: NSUbiquitousKeyValueStore.didChangeExternallyNotification).map { _ in () }
            for await _ in changes {
                self?.cloudDidChange()
            }
        }
    }

    /// Starts over: no streak, and every setting back to how it was on first open.
    func clearData() {
        preferences.clearAll()
        AlarmLog.clear()
        fajrLog = FajrLog()
        method = preferences.method
        offsetMinutes = preferences.offsetMinutes
        isAlarmOn = preferences.isAlarmOn
        sound = preferences.sound
        challenges = preferences.challenges
        difficulty = preferences.difficulty
    }

    private func cloudDidChange() {
        preferences.takeCloudChanges()
        if method != preferences.method { method = preferences.method }
        if offsetMinutes != preferences.offsetMinutes { offsetMinutes = preferences.offsetMinutes }
        if isAlarmOn != preferences.isAlarmOn { isAlarmOn = preferences.isAlarmOn }
        if sound != preferences.sound { sound = preferences.sound }
        if challenges != preferences.challenges { challenges = preferences.challenges }
        if difficulty != preferences.difficulty { difficulty = preferences.difficulty }
        if fajrLog != preferences.fajrLog { fajrLog = preferences.fajrLog }
    }

    /// Opens the screen asked for in demo mode, for screenshots.
    private func openDemoScreen() {
        switch DemoMode.screen {
        case "challenge":
            wakeSession = WakeSession(kinds: challenges, difficulty: difficulty, mode: .alarm)
        case "done":
            wakeSession = WakeSession(kinds: challenges, difficulty: difficulty, mode: .alarm, firstStep: challenges.count)
        case "prayed":
            checkIn = CheckIn(day: today, answer: true)
        case "missed":
            checkIn = CheckIn(day: today, answer: false)
        default:
            break
        }
    }

    // MARK: - Times

    private var plan: AlarmPlan? {
        place.map { AlarmPlan(coordinates: $0.coordinates, method: method, offsetMinutes: offsetMinutes, zone: .current) }
    }

    private var today: LocalDate { LocalDate.today(in: .current, now: now) }

    /// The morning the next alarm rings on.
    var nextWindow: FajrWindow? { plan?.nextWindow(from: now) }

    var nextAlarmTime: Date? { nextWindow?.alarmTime(offsetMinutes: offsetMinutes) }

    /// The offset the next alarm actually rings at, once kept inside that morning's window.
    var effectiveOffsetMinutes: Int {
        guard let nextWindow, let nextAlarmTime else { return offsetMinutes }
        return nextWindow.offsetMinutes(for: nextAlarmTime)
    }

    var isNextAlarmToday: Bool { nextWindow?.day == today }

    var cityName: String? { place?.city }

    /// This morning's Fajr and sunrise.
    var todayWindow: FajrWindow? { plan?.window(on: today) }

    var todayDate: LocalDate { today }

    // MARK: - Streaks

    var currentStreak: Int { fajrLog.currentStreak(today: today) }

    var longestStreak: Int { fajrLog.longestStreak }

    /// Whether to ask on Home about this morning: Fajr has come in and there's no answer yet.
    var isTodayUnanswered: Bool {
        guard let todayWindow, fajrLog.status(on: today) == nil else { return false }
        return now >= todayWindow.fajr
    }

    func openCheckIn(for day: LocalDate) {
        guard wakeSession == nil else { return }
        checkIn = CheckIn(day: day)
    }

    func record(_ prayed: Bool, on day: LocalDate) {
        fajrLog.record(prayed, on: day)
        if !DemoMode.isOn { notifier.cancel(for: day) }
    }

    func clearRecord(on day: LocalDate) {
        fajrLog.clear(day)
    }

    /// After a missed Fajr: tomorrow's alarm 10 minutes earlier, as far as the window allows.
    func ringEarlier() {
        offsetMinutes = max(offsetMinutes - 10, -FajrWindow.leadMinutes)
    }

    var canRingEarlier: Bool { offsetMinutes > -FajrWindow.leadMinutes }

    /// After a missed Fajr: harder challenges, to be properly awake.
    func makeChallengesHarder() {
        difficulty = difficulty == .easy ? .normal : .hard
    }

    var canMakeChallengesHarder: Bool { difficulty != .hard && !challenges.isEmpty }

    var isAlarmBlocked: Bool { alarmAuthorization == .denied }

    // MARK: - Settings

    /// Sets the alarm to [time] on the morning of [window]; later mornings keep the same distance from Fajr.
    func setAlarmTime(_ time: Date, in window: FajrWindow) {
        offsetMinutes = window.offsetMinutes(for: time)
    }

    /// Whether [kind] is one of the challenges; setting it adds or removes it.
    subscript(challenge kind: ChallengeKind) -> Bool {
        get { challenges.contains(kind) }
        set {
            let picked = Set(challenges).union(newValue ? [kind] : []).subtracting(newValue ? [] : [kind])
            challenges = ChallengeKind.allCases.filter(picked.contains)
        }
    }

    // MARK: - Location

    /// Finds the location now, saying so if it can't.
    func locate() async {
        isLocating = true
        defer { isLocating = false }
        do {
            try await updatePlace()
            await syncTask?.value
        } catch let error as LocationError {
            errorMessage = error.message
        } catch {
            errorMessage = LocationError.unavailable.message
        }
    }

    private func updatePlace() async throws {
        let found = try await locationService.currentPlace()
        preferences.locatedAt = .now
        // The city's name may be missing when offline: keep the last one for the same place.
        let city = found.city ?? (place.map { $0.isNear(found) } == true ? place?.city : nil)
        let updated = SavedPlace(latitude: found.latitude, longitude: found.longitude, city: city)
        if updated != place { place = updated }
    }

    /// Finds the location again when it's old, quietly: on failure the last one stays.
    private func updatePlaceIfStale() async {
        guard place != nil, !isLocating else { return }
        if let locatedAt = preferences.locatedAt, Date.now.timeIntervalSince(locatedAt) < Self.locationMaxAge { return }
        isLocating = true
        defer { isLocating = false }
        try? await updatePlace()
    }

    // MARK: - App lifecycle

    /// Brings everything up to date; called when the app opens or comes to the front.
    func refresh() async {
        now = .now
        // The demo leaves your alarms and location alone.
        guard !DemoMode.isOn else { return }
        startWakeIfPending()
        await updatePlaceIfStale()
        scheduleSync()
        await syncTask?.value
    }

    // MARK: - Challenges

    /// Wake Up was tapped on a ringing alarm.
    func alarmDidWake() {
        now = .now
        startWakeIfPending()
    }

    /// Shows the challenges when the alarm rang and they aren't done yet. Opening the
    /// app any way while it rings (its banner, its icon) counts as Wake Up.
    private func startWakeIfPending() {
        guard wakeSession == nil, !challenges.isEmpty else { return }
        if let ringing = scheduler.ringingAlarmID {
            wakeState.markPending(isTest: wakeState.isTest(ringing.uuidString))
        }
        guard wakeState.pendingSince != nil else { return }
        let isTest = wakeState.pendingIsTest
        if !isTest, wakeState.isCompleted(on: today) {
            // Left over from a morning already done.
            wakeState.clearPending()
            AlarmLog.add("Wake-up already done today")
            return
        }
        checkIn = nil
        wakeSession = WakeSession(kinds: challenges, difficulty: difficulty, mode: isTest ? .test : .alarm)
        AlarmLog.add("Challenges opened")
        // The sound goes on until the last challenge, and closing the app doesn't stop it.
        alarmKeeper.start(sound: sound, isTest: isTest)
    }

    func startPractice() {
        guard !challenges.isEmpty else { return }
        wakeSession = WakeSession(kinds: challenges, difficulty: difficulty, mode: .practice)
    }

    /// The last challenge is done: the alarm goes quiet for the morning, and the
    /// question about Fajr is set for a little later.
    func challengesDone(_ session: WakeSession) {
        guard session.mode != .practice else { return }
        alarmKeeper.stop()
        scheduler.cancelReRings()
        scheduler.stopRinging()
        AlarmLog.add("Challenges done")
        if session.mode == .alarm {
            wakeState.markCompleted(on: today)
        } else {
            wakeState.clearPending()
        }
        // After a test the question comes in half a minute, to try it out.
        let delay = session.mode == .test ? 30 : Self.checkInDelay
        var askAt = Date.now.addingTimeInterval(delay)
        if session.mode == .alarm, let sunrise = todayWindow?.sunrise, sunrise > .now.addingTimeInterval(5 * 60) {
            askAt = min(askAt, sunrise)
        }
        let day = today
        Task {
            await notifier.requestAuthorization()
            await notifier.schedule(for: day, at: askAt)
        }
    }

    /// Leaves the challenges once they're done, or practice at any time.
    func closeWakeSession() {
        wakeSession = nil
    }

    /// Rings in 10 seconds with the current sound and challenges.
    func testAlarm() async {
        alarmAuthorization = await scheduler.requestAuthorization()
        guard alarmAuthorization == .authorized else { return }
        do {
            try await scheduler.scheduleTest(in: 10, sound: sound, hasChallenges: !challenges.isEmpty)
        } catch {
            errorMessage = "The test alarm couldn’t be set."
        }
    }

    // MARK: - Alarms

    /// Queues a sync behind any that is running, so two never replace the alarms at once.
    private func scheduleSync() {
        guard !DemoMode.isOn else { return }
        let previous = syncTask
        syncTask = Task {
            await previous?.value
            await sync()
        }
    }

    /// Makes AlarmKit's alarms match the settings: the next mornings when on, none when off.
    private func sync() async {
        now = .now
        guard let plan, isAlarmOn else {
            scheduler.cancelDailyAlarms()
            return
        }
        alarmAuthorization = await scheduler.requestAuthorization()
        guard alarmAuthorization == .authorized else { return }
        do {
            try await scheduler.replaceDailyAlarms(with: plan.alarmTimes(from: now), sound: sound, hasChallenges: !challenges.isEmpty)
            requestBackgroundRefresh()
        } catch {
            errorMessage = "The Fajr alarm couldn’t be set. Open FajrBuddy again to retry."
        }
    }

    /// Asks iOS to wake the app before the scheduled alarms run out.
    private func requestBackgroundRefresh() {
        let request = BGAppRefreshTaskRequest(identifier: Self.refreshTaskID)
        request.earliestBeginDate = Calendar.current.date(byAdding: .day, value: 1, to: now)
        try? BGTaskScheduler.shared.submit(request)
    }
}
