import json
import os
from git.repo import Repo
from git.repo.fun import is_git_dir


class GitRepository(object):
    """
    git仓库管理
    """

    def __init__(self, local_path, repo_url, branch='master'):
        self.local_path = local_path
        self.repo_url = repo_url
        self.repo = None
        self.initial(self.repo_url, branch)

    def initial(self, repo_url, branch):
        """
        初始化git仓库
        :param repo_url:
        :param branch:
        :return:
        """
        if not os.path.exists(self.local_path):
            os.makedirs(self.local_path)
        git_local_path = os.path.join(self.local_path, '.git')
        if not is_git_dir(git_local_path):
            self.repo = Repo.clone_from(repo_url, to_path=self.local_path, branch=branch)
        else:
            self.repo = Repo(self.local_path)

    def pull(self):
        """
        从线上拉最新代码
        :return:
        """
        self.repo.git.pull()

    def branches(self):
        """
        获取所有分支
        :return:
        """
        branches = self.repo.remote().refs
        return [item.remote_head for item in branches if item.remote_head not in ['HEAD', ]]

    def commits(self):
        """
        获取所有提交记录
        :return:
        """
        commit_log = self.repo.git.log('--pretty={"commit":"%h","author":"%an","summary":"%s","date":"%cd"}',
                                       max_count=50,
                                       date='format:%Y-%m-%d %H:%M')
        log_list = commit_log.split("\n")
        return [json.loads(item) for item in log_list]

    def tags(self):
        """
        获取所有tag
        :return:
        """
        return [tag.name for tag in self.repo.tags]

    def tags_exists(self, tag):
        """
        tag是否存在
        :return:
        """
        return tag in self.tags()

    def change_to_branch(self, branch):
        """
        切换分支
        :param branch:
        :return:
        """
        self.repo.git.checkout(branch)

    def change_to_commit(self, branch, commit):
        """
        切换commit
        :param branch:
        :param commit:
        :return:
        """
        self.change_to_branch(branch=branch)
        self.repo.git.reset('--hard', commit)

    def change_to_tag(self, tag):
        """
        切换tag
        :param tag:
        :return:
        """
        self.repo.git.checkout(tag)

    def commit_and_push(self, message, branch=None):
        """提交并推送"""
        self.repo.git.add(A=True)
        self.repo.index.commit(message)
        if branch:
            self.repo.git.push("origin", branch)
        else:
            self.repo.git.push()

    def diff(self, commit1, commit2=None):
        """获取差异"""
        if commit2:
            return self.repo.git.diff(commit1, commit2)
        return self.repo.git.diff(commit1)

    def log(self, max_count=20):
        """获取提交日志"""
        return self.commits()[:max_count]

    def revert(self, commit_hash):
        """回滚到指定 commit"""
        self.repo.git.revert(commit_hash, no_commit=True)
        self.repo.index.commit(f"Revert to {commit_hash}")

    def get_current_commit(self):
        """获取当前 commit hash"""
        return self.repo.head.commit.hexsha

    def create_branch(self, branch_name):
        """创建新分支"""
        self.repo.git.checkout("-b", branch_name)

    def create_tag(self, tag_name, message=""):
        """创建 tag"""
        self.repo.create_tag(tag_name, message=message)
