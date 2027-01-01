// Only ask for values that weren't passed with --define, so that CI can run without a terminal
if !variable::is_set("full-name") {
    let username = variable::get("username");
    variable::set("full-name", variable::prompt("Full name", `${username}`));
}

if !variable::is_set("github-repository") {
    let github_username = variable::prompt("GitHub username", "");
    let project_name = variable::get("project-name");
    let repo = variable::prompt("Git repository", `https://github.com/${github_username}/${project_name}`);
    variable::set("github-repository", repo);
}
