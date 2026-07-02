//  AuthFormViewController.swift
//  Mission PAWssible

import UIKit
import SnapKit

class AuthFormViewController: UIViewController {

    // MARK: - Subviews
    let scrollView = UIScrollView()
    let contentView = UIView()
    let logoContainerView = UIView()
    let logoImageView = UIImageView()
    let heroTitleLabel = UILabel()
    let heroSubtitleLabel = UILabel()
    let orDividerStack = UIStackView()
    let googleSignInButton = AuthFormStyling.makeGoogleSignInButton()

    private var keyboardObservers: [NSObjectProtocol] = []

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = ViewPalette.mainThemeBackground
        scrollView.keyboardDismissMode = .interactive
        setupScrollHierarchy()
        setupLogoAndHero()
        setupGoogleSection()
        setupFormSubviews()
        setupChromeConstraints()
        setupFormConstraints()
        setupAuthKeyboardHandling(scrollView: scrollView, observers: &keyboardObservers)
        setupAuthDismissKeyboardGesture(on: scrollView)
    }

    deinit {
        keyboardObservers.forEach { NotificationCenter.default.removeObserver($0) }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }

    // MARK: - Override points
    func setupFormSubviews() {}

    func setupFormConstraints() {}

    func handleGoogleSignIn(completion: @escaping (String?) -> Void) {}

    // MARK: - Configuration
    func setNavigationTitle(_ title: String) {
        self.title = title
    }

    func setHero(title: String, subtitle: String) {
        heroTitleLabel.text = title
        heroSubtitleLabel.text = subtitle
    }

    func installGoogleSignInConstraints(below view: UIView) {
        orDividerStack.snp.makeConstraints {
            $0.top.equalTo(view.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(20)
        }

        googleSignInButton.snp.makeConstraints {
            $0.top.equalTo(orDividerStack.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(52)
        }
    }

    // MARK: - Actions
    @objc func googleSignInTapped() {
        view.endEditing(true)
        handleGoogleSignIn { [weak self] errorKey in
            guard let self, let errorKey else { return }
            self.showErrorAlert(message: errorKey.localized)
        }
    }

    // MARK: - Private
    private func setupScrollHierarchy() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        scrollView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }

        contentView.snp.makeConstraints {
            $0.edges.equalTo(scrollView.contentLayoutGuide)
            $0.width.equalTo(scrollView.frameLayoutGuide)
        }
    }

    private func setupLogoAndHero() {
        AuthFormStyling.styleAuthLogo(
            container: logoContainerView,
            imageView: logoImageView
        )
        FormScreenStyling.styleAuthHeroTitle(heroTitleLabel)
        FormScreenStyling.styleSecondaryCenteredBody(heroSubtitleLabel)

        [logoContainerView, heroTitleLabel, heroSubtitleLabel].forEach { contentView.addSubview($0) }
        logoContainerView.addSubview(logoImageView)
    }

    private func setupGoogleSection() {
        AuthFormStyling.configureOrDivider(orDividerStack)
        googleSignInButton.addTarget(self, action: #selector(googleSignInTapped), for: .touchUpInside)
        [orDividerStack, googleSignInButton].forEach { contentView.addSubview($0) }
    }

    private func setupChromeConstraints() {
        logoContainerView.snp.makeConstraints {
            $0.top.equalToSuperview().offset(24)
            $0.centerX.equalToSuperview()
            $0.size.equalTo(120)
        }

        logoImageView.snp.makeConstraints {
            $0.edges.equalToSuperview().inset(24)
        }

        heroTitleLabel.snp.makeConstraints {
            $0.top.equalTo(logoContainerView.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(24)
        }

        heroSubtitleLabel.snp.makeConstraints {
            $0.top.equalTo(heroTitleLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(24)
        }
    }
}
