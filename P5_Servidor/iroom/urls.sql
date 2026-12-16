DROP TABLE IF EXISTS urls;
CREATE TABLE urls (
	codigo VARCHAR(20) PRIMARY KEY,
	url VARCHAR(255)
);
INSERT INTO urls VALUES ('Git1', 'https://opensource.com/article/22/9/git-configuration-linux');
INSERT INTO urls VALUES ('Flask1','https://realpython.com/flask-connexion-rest-api/');
INSERT INTO urls VALUES ('Flask2', 'https://blog.logrocket.com/creating-python-rest-apis-flask-connexion-sqlalchemy/');
