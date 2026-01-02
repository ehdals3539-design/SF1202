package org.zerock.service;

import java.util.List;

import org.zerock.dto.BoardDTO;
import org.zerock.dto.PageDTO;

public interface BoardService {

    // 목록 조회. 페이지 정보와 검색 조건에 맞는 데이터를 가져옵니다.
    List<BoardDTO> getList(PageDTO pageDTO);

    // 전체 글 수 조회. 페이징 처리를 위해 전체 데이터 개수가 필요합니다.
    int getTotalCount(PageDTO pageDTO);

    // 상세 조회 (조회수 증가 포함). 일반적인 글 읽기에 사용합니다.
    BoardDTO getOne(Long bno);

    // 상세 조회 (조회수 증가 없음). 수정 화면 등에서 데이터만 필요할 때 사용합니다.
    BoardDTO getOneWithoutViewCount(Long bno);

    // 글 등록. 새 게시글을 저장합니다.
    int register(BoardDTO board);

    // 글 수정. 게시글 내용을 변경합니다.
    int modify(BoardDTO board);

    // 글 삭제. 게시글을 숨김 처리합니다.
    int remove(Long bno);
}
