//  OnboardingViewController.swift
//  Mission PAWssible
//  Экран онбординга при первом запуске приложения.

import UIKit
import SnapKit

final class OnboardingViewController: UIViewController {

    // MARK: - ViewModel
    private let viewModel: OnboardingViewModelLogic

    // MARK: - Subviews
    private let pageScrollView = UIScrollView()
    private let pagesStack = UIStackView()
    private let pageControl = UIPageControl()
    private let registerButton = UIButton(type: .system)
    private let loginButton = UIButton(type: .system)

    // MARK: - Init
    init(viewModel: OnboardingViewModelLogic) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
        buildPages()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = ViewPalette.mainThemeBackground
    }

    private func setupSubviews() {
        pageScrollView.isPagingEnabled = true
        pageScrollView.showsHorizontalScrollIndicator = false
        pageScrollView.delegate = self

        pagesStack.axis = .horizontal
        pagesStack.alignment = .fill
        pagesStack.distribution = .fillEqually

        pageControl.isUserInteractionEnabled = false
        pageControl.numberOfPages = viewModel.steps.count
        OnboardingStyling.stylePageControl(pageControl)

        registerButton.setTitle("register_button".localized, for: .normal)
        ButtonStyling.stylePrimary(registerButton)
        registerButton.addTarget(self, action: #selector(registerTapped), for: .touchUpInside)

        loginButton.setTitle("login_button".localized, for: .normal)
        ButtonStyling.styleOutlined(loginButton)
        loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)

        [
            pageScrollView,
            pageControl,
            registerButton,
            loginButton
        ]
        .forEach { view.addSubview($0) }
        pageScrollView.addSubview(pagesStack)
    }

    private func setupConstraints() {
        loginButton.snp.makeConstraints {
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.bottom.equalTo(view.safeAreaLayoutGuide).offset(-16)
            $0.height.equalTo(52)
        }

        registerButton.snp.makeConstraints {
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.bottom.equalTo(loginButton.snp.top).offset(-12)
            $0.height.equalTo(52)
        }

        pageControl.snp.makeConstraints {
            $0.centerX.equalToSuperview()
            $0.bottom.equalTo(registerButton.snp.top).offset(-20)
        }

        pageScrollView.snp.makeConstraints {
            $0.top.equalTo(view.safeAreaLayoutGuide)
            $0.leading.trailing.equalToSuperview()
            $0.bottom.equalTo(pageControl.snp.top).offset(-8)
        }

        pagesStack.snp.makeConstraints {
            $0.edges.equalTo(pageScrollView.contentLayoutGuide)
            $0.height.equalTo(pageScrollView.frameLayoutGuide)
        }
    }

    // MARK: - Bindings
    private func buildPages() {
        viewModel.steps.forEach { step in
            let page = OnboardingPageView()
            page.configure(with: step)
            pagesStack.addArrangedSubview(page)
            page.snp.makeConstraints {
                $0.width.equalTo(pageScrollView.frameLayoutGuide)
            }
        }
    }

    // MARK: - Actions
    @objc private func registerTapped() {
        viewModel.registerTapped()
    }

    @objc private func loginTapped() {
        viewModel.loginTapped()
    }
}

// MARK: - UIScrollViewDelegate
// При каждом движении скролла смотрим, насколько экран сдвинулся, делим на ширину одной страницы и подсвечиваем соответствующую точку в pageControl
extension OnboardingViewController: UIScrollViewDelegate {

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard scrollView.bounds.width > 0 else { return }
        let page = Int(round(scrollView.contentOffset.x / scrollView.bounds.width))
        pageControl.currentPage = min(max(page, 0), viewModel.steps.count - 1)
    }
}
