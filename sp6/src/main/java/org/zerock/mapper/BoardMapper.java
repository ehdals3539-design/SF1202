package org.zerock.mapper;

import java.util.List;

import org.zerock.dto.BoardDTO;
import org.zerock.dto.PageDTO;

public interface BoardMapper {

	// 게시글 등록. 작성한 글을 DB에 저장합니다.
	int insert(BoardDTO dto);

	// 게시글 목록 조회. 페이징과 검색 조건을 반영하여 데이터를 가져옵니다.
	List<BoardDTO> getList(PageDTO pageDTO);

	// 전체 게시글 수 조회. 페이징 계산을 위해 총 데이터 개수가 필요합니다.
	int getTotalCount(PageDTO pageDTO);

	// 조회수 증가. 글 상세보기 시 조회수를 1 올립니다.
	void incrementViewCount(Long bno);

	// 게시글 수정. 제목이나 내용을 변경합니다.
	int update(BoardDTO board);

	// 게시글 삭제. '삭제됨' 플래그를 설정하여 화면에서 숨깁니다.
	int delete(Long bno);

	// 게시글 상세 조회. 특정 번호의 게시글 내용을 가져옵니다.
	BoardDTO getOne(Long bno);
}
