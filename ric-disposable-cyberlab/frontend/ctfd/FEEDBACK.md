# Student feedback and page layout

Use the CTFd core theme. In Admin → Pages, save [feedback.html](pages/feedback.html) as HTML with title **Feedback** and route **feedback**. Keep it published and visible to guests. Publish [index.html](pages/index.html) at the existing **index** route. The theme header in Admin → Config → Theme can include [public-navigation.html](theme/public-navigation.html) once alongside existing header content. The CSS changes menu spacing and tablet behavior. Keep the existing theme, analytics and other settings.

- **Solved challenges** · The picker opens the corresponding challenge. A signed-in solver can use CTFd’s rating and optional review. In Admin → Challenges, open the challenge and select the star icon to view Ratings. Public mode displays totals. Admins see who submitted the review. No points are awarded for feedback.
- **General suggestions** · The public GitHub form lives in [cloudx-feedback.yml](../../../.github/ISSUE_TEMPLATE/cloudx-feedback.yml). It accepts feedback from people who have only seen a demo. Review submissions in [Issues](https://github.com/hdog27/Cloudx-CTF/issues). Keep secrets and solutions out of issues.
- **Direct reply** · Reviewers can draft a note, copy it and send it to the person who invited them. The scratchpad has no submit action, network request or local storage. It does not deliver messages. The contact link leads to the project owner’s existing public contact page.

## Checks after a restore

1. Confirm that the page routes and the challenge IDs match this installation. The hosted catalog uses IDs 1–25 and the display title “Pacu Assessment Debrief” for 19. The picker uses these hosted titles. A fresh import can assign other IDs.
2. On a phone, open the menu, select Feedback and check a challenge link. Check the fallback links with scripts disabled.
3. Use an authorized test participant to verify a rating after a solve. Avoid submitting test issues publicly.
4. For a pilot, ask what the reviewer would change first and which measurable outcome would justify trying the lab. Confirm permission before attributing quotes. A public suggestion alone does not establish adoption.
