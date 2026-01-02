package org.zerock.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Param;
import org.zerock.dto.ReplyDTO;

public interface ReplyMapper {

    // 댓글 등록. 작성된 댓글을 DB에 저장합니다.
    int insert(ReplyDTO replyDTO);

    // 댓글 조회. 특정 댓글 하나를 가져옵니다. (수정 전 확인용)
    ReplyDTO read(Long rno);

    // 댓글 삭제. '삭제됨' 상태로 변경하여 화면에서 숨깁니다.
    int delete(Long rno);

    // 댓글 수정. 댓글 내용을 변경합니다.
    int update(ReplyDTO replyDTO);

    // 댓글 목록 조회. 특정 게시글의 댓글을 페이지 단위로 가져옵니다.
    List<ReplyDTO> listOfBoard(@Param("bno") Long bno, @Param("skip") int skip, @Param("limit") int limit);

    // 전체 댓글 수 조회. 댓글 페이징 처리를 위해 필요합니다.
    int countOfBoard(Long bno);
}
