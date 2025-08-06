-- 데이터베이스 생성 및 테이블 생성 SQL 스크립트

-- 'travel' 데이터베이스가 존재하면 삭제
DROP DATABASE IF EXISTS travel;

-- 'travel' 데이터베이스 생성 (UTF-8 문자셋 사용)
CREATE DATABASE IF NOT EXISTS travel CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- 'travel' 데이터베이스 사용
USE travel;

-- 사용자 정보를 저장하는 'user' 테이블 생성
CREATE TABLE IF NOT EXISTS user (
    idx INT AUTO_INCREMENT PRIMARY KEY, -- 사용자 고유 ID
    user_id VARCHAR(250) NOT NULL UNIQUE, -- 사용자 이름 (고유)
    user_pw VARCHAR(250) NOT NULL, -- 비밀번호
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- 가입일
);


-- 게시글 정보를 저장하는 'post' 테이블 생성
CREATE TABLE IF NOT EXISTS post (
    idx INT AUTO_INCREMENT PRIMARY KEY, -- 게시글의 고유 ID (자동 증가)
    user_idx INT NOT NULL, -- 작성자 ID
    title VARCHAR(255) NOT NULL, -- 게시글 제목
    content TEXT NOT NULL, -- 게시글 내용
    country VARCHAR(255), -- 여행한 국가
    travel_date DATE, -- 여행 날짜
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, -- 작성일
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, -- 수정일
    FOREIGN KEY (user_idx) REFERENCES user(idx) ON DELETE CASCADE -- 외래 키: user 테이블의 id 참조
);

-- 게시글 미디어(사진/동영상) 정보를 저장하는 'post_media' 테이블 생성
CREATE TABLE IF NOT EXISTS post_media (
    idx INT AUTO_INCREMENT PRIMARY KEY, -- 미디어 고유 ID
    post_idx INT NOT NULL, -- 해당 미디어가 속한 게시글 ID
    media_path VARCHAR(255) NOT NULL, -- 미디어 파일 경로
    media_type VARCHAR(20), -- 미디어 타입 ('image', 'video')
    FOREIGN KEY (post_idx) REFERENCES post(idx) ON DELETE CASCADE -- 외래 키: post 테이블의 id 참조
);

-- 댓글 정보를 저장하는 'comment' 테이블 생성
CREATE TABLE IF NOT EXISTS comment (
    idx INT AUTO_INCREMENT PRIMARY KEY, -- 댓글 고유 ID
    post_idx INT NOT NULL, -- 해당 댓글이 속한 게시글 ID
    user_name VARCHAR(200) NOT NULL, -- 댓글 작성자 ID
    content TEXT NOT NULL, -- 댓글 내용
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, -- 작성일
    FOREIGN KEY (post_idx) REFERENCES post(idx) ON DELETE CASCADE -- 외래 키: post 테이블의 id 참조
);

-- '좋아요' 정보를 저장하는 'likes' 테이블 생성
CREATE TABLE IF NOT EXISTS likes (
    user_idx INT NOT NULL, -- '좋아요'를 누른 사용자 ID
    post_idx INT NOT NULL, -- '좋아요'를 받은 게시글 ID
    PRIMARY KEY (user_idx, post_idx), -- 복합 기본 키: 동일한 사용자가 동일한 게시글에 여러 번 '좋아요'를 누르는 것을 방지
    FOREIGN KEY (user_idx) REFERENCES user(idx) ON DELETE CASCADE,
    FOREIGN KEY (post_idx) REFERENCES post(idx) ON DELETE CASCADE
);

