#!/usr/bin/env python3
"""
信号生成前的数据采集脚本。
作为 Hermes cron job 的 script 参数运行，stdout 会注入到 prompt 中。
"""
import json
import subprocess
import sys
from datetime import datetime

def fetch_hn_top(limit=30):
    """获取 HN top stories"""
    try:
        result = subprocess.run(
            ["curl", "-s", "https://hacker-news.firebaseio.com/v0/topstories.json"],
            capture_output=True, text=True, timeout=10
        )
        ids = json.loads(result.stdout)[:limit]
        stories = []
        for sid in ids:
            r = subprocess.run(
                ["curl", "-s", f"https://hacker-news.firebaseio.com/v0/item/{sid}.json"],
                capture_output=True, text=True, timeout=5
            )
            item = json.loads(r.stdout)
            if item and item.get("title"):
                stories.append({
                    "title": item["title"],
                    "score": item.get("score", 0),
                    "comments": item.get("descendants", 0),
                    "url": item.get("url", f"https://news.ycombinator.com/item?id={sid}"),
                    "hn_link": f"https://news.ycombinator.com/item?id={sid}"
                })
        return stories
    except Exception as e:
        return [{"error": str(e)}]

def main():
    today = datetime.now().strftime("%Y-%m-%d")
    print(f"# 数据采集 — {today}")
    print()

    # HN Top Stories
    print("## Hacker News Top 30")
    stories = fetch_hn_top(30)
    for i, s in enumerate(stories, 1):
        if "error" in s:
            print(f"  [ERROR] {s['error']}")
            continue
        print(f"{i}. [{s['score']}分 / {s['comments']}评论] {s['title']}")
        print(f"   链接: {s['url']}")
        print(f"   HN: {s['hn_link']}")
        print()

    print("---")
    print(f"采集时间: {datetime.now().isoformat()}")
    print(f"数据源: Hacker News API")

if __name__ == "__main__":
    main()
