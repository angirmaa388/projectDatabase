Drop DATABASE promotion_app;
CREATE DATABASE promotion_app;

USE promotion_app;

CREATE TABLE users(
	user_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(150),
    email VARCHAR(150),
    user_password VARCHAR(150),
    user_status VARCHAR(20)
);

CREATE TABLE posts(
	post_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    post_text TEXT,
    file_path VARCHAR(300),
    file_type VARCHAR(100),
    posted_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    user_id BIGINT, 
	FOREIGN KEY (user_id)
		REFERENCES users (user_id)
);
CREATE TABLE likes(
	post_like_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    liked_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    post_id BIGINT, 
	FOREIGN KEY (post_id)
		REFERENCES posts (post_id),
    user_id BIGINT, 
	FOREIGN KEY (user_id)
		REFERENCES users (user_id)
);
CREATE TABLE post_comment(
	post_comment_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    comment_text TEXT,
    commented_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    post_id BIGINT, 
	FOREIGN KEY (post_id)
		REFERENCES posts (post_id),
    user_id BIGINT, 
	FOREIGN KEY (user_id)
		REFERENCES users (user_id)
);

CREATE TABLE token(
	token_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    token VARCHAR(1500),
    is_logged_out BOOLEAN DEFAULT FALSE,
    logout_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    user_id BIGINT, 
	FOREIGN KEY (user_id)
		REFERENCES users (user_id)
);


