"""REVLOG 모든 화면 캡처 → 0_docx/app_screens/*.png

사전 조건:
  1) flutter build web --release
  2) build/web 를 127.0.0.1:8099 로 서빙 (python -m http.server 8099 --bind 127.0.0.1)
  3) playwright + chromium 설치 (python -m playwright install chromium)
실행: python tool/capture_screens.py
"""
import os
import time
from playwright.sync_api import sync_playwright

BASE = "http://127.0.0.1:8099"
OUT = r"C:\Users\eunch\OneDrive\Desktop\0_Revlog\0_docx\app_screens"
os.makedirs(OUT, exist_ok=True)

# (loggedIn, onboarded, tutorialDone)
MAIN = ("true", "true", "true")


def seed(page, logged, onboarded, tut):
    page.evaluate(
        """([l,o,t])=>{
            localStorage.setItem('flutter.auth.loggedIn',l);
            localStorage.setItem('flutter.auth.onboarded',o);
            if(t===null){localStorage.removeItem('flutter.tutorial.done');}
            else{localStorage.setItem('flutter.tutorial.done',t);}
        }""",
        [logged, onboarded, tut if tut is not None else None],
    )


def wait_flutter(page, timeout=20000):
    page.wait_for_selector("flutter-view", timeout=timeout)
    time.sleep(1.2)


def goto_hash(page, route, settle=1.2):
    page.evaluate("(r)=>{location.hash='#'+r;}", route)
    time.sleep(settle)


def shot(page, name):
    path = os.path.join(OUT, name)
    page.screenshot(path=path)
    print("saved", path)


def main():
    with sync_playwright() as p:
        browser = p.chromium.launch()
        # 출력 1080 × 2340 (FHD+ 세로): 논리 360×780 × dpr 3
        ctx = browser.new_context(viewport={"width": 360, "height": 780}, device_scale_factor=3)
        page = ctx.new_page()
        page.goto(BASE)
        wait_flutter(page)

        # 0. 스플래시 (1.3초 내 캡처)
        seed(page, *MAIN)
        page.evaluate("()=>{location.hash='#/splash';}")
        time.sleep(0.4)
        shot(page, "00_splash.png")

        # 1. 로그인 (로그아웃 상태)
        page.evaluate("()=>{localStorage.clear();}")
        page.reload()
        wait_flutter(page)
        goto_hash(page, "/login")
        shot(page, "01_login.png")

        # 2. 온보딩 (로그인 O, 온보딩 X)
        seed(page, "true", "false", "true")
        page.reload(); wait_flutter(page)
        goto_hash(page, "/onboarding")
        shot(page, "02_onboarding.png")

        # 메인 (로그인 O, 온보딩 O, 튜토리얼 완료)
        seed(page, *MAIN)
        page.reload(); wait_flutter(page)

        pages = [
            ("/home", "03_home.png"),
            ("/schedule", "04_schedule.png"),
            ("/session", "05_session.png"),
            ("/exam", "06_exam.png"),
        ]
        for route, name in pages:
            goto_hash(page, route)
            shot(page, name)

        # 함께(메인) — 라이트 단일 스크롤. 그룹/학교 상세는 /battle, /school-battle (15,16).
        goto_hash(page, "/together")
        shot(page, "07_together_main.png")

        rest = [
            ("/portfolio", "10_portfolio.png"),
            ("/stats", "11_stats.png"),
            ("/review", "12_review.png"),
            ("/settings", "13_settings.png"),
            ("/friends", "14_friends.png"),
            ("/battle", "15_group_battle_detail.png"),
            ("/school-battle", "16_school_battle_detail.png"),
            ("/team-style", "17_team_style.png"),
            ("/focus-lock", "18_focus_lock.png"),
            ("/study-proof", "19_study_proof.png"),
            ("/dayframe", "20_dayframe.png"),
            ("/lock-widget", "21_lock_widget.png"),
            ("/notifications", "22_notifications.png"),
        ]
        for route, name in rest:
            goto_hash(page, route)
            shot(page, name)

        # 튜토리얼 오버레이 (튜토리얼 미완료)
        seed(page, "true", "true", None)
        page.reload(); wait_flutter(page)
        goto_hash(page, "/home", settle=1.6)
        shot(page, "23_tutorial.png")

        browser.close()
        print("DONE ->", OUT)


if __name__ == "__main__":
    main()
