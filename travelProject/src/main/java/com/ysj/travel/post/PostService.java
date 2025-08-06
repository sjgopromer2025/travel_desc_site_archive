package com.ysj.travel.post;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.UUID;

import javax.imageio.ImageIO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import com.ysj.travel.HomeController;
import com.ysj.travel.post.dto.PostDto;
import com.ysj.travel.post.dto.PostMediaDto;
import com.ysj.travel.post.mapper.PostMapper;
import com.ysj.travel.post.mapper.PostMediaMapper;

// 게시글 관련 비즈니스 로직을 처리하는 서비스 클래스
@Service
public class PostService {

	private final HomeController homeController;

	private final PostMapper postMapper;
	private final PostMediaMapper postMediaMapper;
	private String uploadDir;

	@Autowired
	public PostService(PostMapper postMapper, PostMediaMapper postMediaMapper,
			@Value("${file.upload-dir}") String uploadDir, HomeController homeController) {
		this.postMapper = postMapper;
		this.postMediaMapper = postMediaMapper;
		this.uploadDir = uploadDir;
		this.homeController = homeController;
	}

	// 모든 게시글을 가져오는 메서드
	public List<PostDto> findAll() {
//		List<PostDto> t = postMapper.findAll();
//		System.out.println(t);
		return postMapper.findAll();
	}

	// ID로 특정 게시글을 가져오는 메서드
	public PostDto findPostByIdx(int idx) {
		return postMapper.findPostByIdx(idx);
	}

	// ID로 특정 게시글의 파일 정보를 메서드
	public List<PostMediaDto> findMediaByPostIdx(int idx) {
		return postMediaMapper.findMediaByPostIdx(idx);
	}

	// 키워드로 게시글 리스트 정보를 가져오는 메서드
	public List<PostDto> findSearchList(String keyWord) {
		return postMapper.findPostByKeyWord(keyWord);
	}

	// 게시글 저장 & 파일 저장
	@Transactional
	public void createPost(PostDto postDto) {
		postMapper.createPost(postDto);

		System.out.println(postDto.toString());
		List<MultipartFile> files = postDto.getMediaFiles();

		// postMedia 폴더 생성
		Path mediaFolderPath = Paths.get(uploadDir + "postMedia");
		try {
			Files.createDirectories(mediaFolderPath); // 존재하지 않으면 자동 생성x
		} catch (Exception e) {
			throw new RuntimeException("미디어 디렉토리 생성 실패", e);
		}

		if (files != null && !files.isEmpty()) {
			for (MultipartFile file : files) {
				if (!file.isEmpty()) {
					try {
						String originalName = file.getOriginalFilename();
						String safeName = originalName.replaceAll("[^a-zA-Z0-9\\.\\-]", "_");
						String fileName = UUID.randomUUID() + "_" + safeName;
						System.out.println(file.getOriginalFilename());

						Path savePath = mediaFolderPath.resolve(fileName); // 안전한 경로 조합
						file.transferTo(savePath.toFile()); // 원본 파일 저장

						String mediaType = getMediaType(file);

						// 썸네일 생성 (이미지인 경우만)
						if (mediaType != null && mediaType.startsWith("image")) {
							String thumbFileName = "thumb_" + fileName; // 썸내일 이미지 저장
							Path thumbPath = mediaFolderPath.resolve(thumbFileName);
							this.generateThumbnail(savePath.toFile(), thumbPath.toFile(), 320, 180);
						}

						// 파일 정보 생성
						PostMediaDto media = new PostMediaDto();
						media.setPostIdx(postDto.getIdx());
						media.setMediaPath(fileName);
						media.setMediaType(mediaType);

						// 게시글 업로드 정보 입력
						postMediaMapper.createPostMedia(media);
					} catch (IOException e) {
						throw new RuntimeException("파일 업로드 실패", e);
					}
				}
			}
		}
	}

	// 파일 타입 확인
	private String getMediaType(MultipartFile file) {
		String contentType = file.getContentType();
		if (contentType != null) {
			if (contentType.startsWith("image"))
				return "image";
			if (contentType.startsWith("video"))
				return "video";
		}
		return "unknown";
	}

	// 썸네일 이미지 생성
	private void generateThumbnail(File originalFile, File thumbnailFile, int width, int height) throws IOException {
		BufferedImage originalImg = ImageIO.read(originalFile);

		BufferedImage resizedImg = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
		Graphics2D g = resizedImg.createGraphics();
		g.drawImage(originalImg, 0, 0, width, height, null);
		g.dispose();

		ImageIO.write(resizedImg, "jpg", thumbnailFile);
	}

}
