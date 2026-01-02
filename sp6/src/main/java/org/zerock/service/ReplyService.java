package org.zerock.service;

import org.zerock.dto.PageDTO;
import org.zerock.dto.ReplyDTO;

public interface ReplyService {

    // 왜 필요한가요?
    // - 댓글 등록 로직을 처리하고, 등록된 번호를 반환해서 후처리를 하기 위해 필요해요.
    Long register(ReplyDTO replyDTO);

    // - 댓글 내용을 확인하는 로직을 처리하기 위해 필요해요.
    ReplyDTO read(Long rno);

    // - 댓글 수정 로직을 처리하기 위해 필요해요.
    void modify(ReplyDTO replyDTO);

    // - 댓글 삭제 로직을 처리하기 위해 필요해요.
    void remove(Long rno);

    // - 댓글 목록과 전체 개수(count)를 한 번에 묶어서 반환하기 위해 필요해요.
    // (화면에서 목록도 보여주고 페이징 처리도 해야 하니까요)
    Object getList(Long bno, PageDTO pageDTO);
}
