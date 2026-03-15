from aw_core.config import load_config_toml

default_config = """
[server]
host = "localhost"
port = "5600"
storage = "peewee"
cors_origins = ""
allowed_hosts = "arika.giraffe.ge"
auth_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJjb21wYW55X2lkIjoiNTA3ZjFmNzdiY2Y4NmNkNzk5NDM5MDExIiwibmFtZSI6ImFjY2Vzc190b2tlbiIsImNvbXBhbnkiOiJYMiIsImlhdCI6MTc3MzYwMzA0NSwiZXhwIjoxODA1MTM5MDQ1fQ.sXv0ydMZJxpJwdzmhM2cPztk4kg6N_H2ejmtK8aOKHk"

[server.custom_static]

[server-testing]
host = "localhost"
port = "5666"
storage = "peewee"
cors_origins = ""
allowed_hosts = ""
auth_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJjb21wYW55X2lkIjoiNTA3ZjFmNzdiY2Y4NmNkNzk5NDM5MDExIiwibmFtZSI6ImFjY2Vzc190b2tlbiIsImNvbXBhbnkiOiJYMiIsImlhdCI6MTc3MzYwMzA0NSwiZXhwIjoxODA1MTM5MDQ1fQ.sXv0ydMZJxpJwdzmhM2cPztk4kg6N_H2ejmtK8aOKHk"

[server-testing.custom_static]
""".strip()

config = load_config_toml("aw-server", default_config)
