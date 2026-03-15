from aw_core.config import load_config_toml

default_config = """
[server]
hostname = "ageless-liliana-reverberantly.ngrok-free.dev"
port = "443"
protocol = "https"
auth_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJjb21wYW55X2lkIjoiNTA3ZjFmNzdiY2Y4NmNkNzk5NDM5MDExIiwibmFtZSI6ImFjY2Vzc190b2tlbiIsImNvbXBhbnkiOiJYMiIsImlhdCI6MTc3MzYwMzA0NSwiZXhwIjoxODA1MTM5MDQ1fQ.sXv0ydMZJxpJwdzmhM2cPztk4kg6N_H2ejmtK8aOKHk"

[client]
commit_interval = 10

[server-testing]
hostname = "ageless-liliana-reverberantly.ngrok-free.dev"
port = "443"
protocol = "https"
auth_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJjb21wYW55X2lkIjoiNTA3ZjFmNzdiY2Y4NmNkNzk5NDM5MDExIiwibmFtZSI6ImFjY2Vzc190b2tlbiIsImNvbXBhbnkiOiJYMiIsImlhdCI6MTc3MzYwMzA0NSwiZXhwIjoxODA1MTM5MDQ1fQ.sXv0ydMZJxpJwdzmhM2cPztk4kg6N_H2ejmtK8aOKHk"

[client-testing]
commit_interval = 5
""".strip()


def load_config():
    return load_config_toml("aw-client", default_config)
