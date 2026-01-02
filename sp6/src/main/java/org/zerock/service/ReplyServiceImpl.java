package org.zerock.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.zerock.dto.PageDTO;
import org.zerock.dto.ReplyDTO;
import org.zerock.mapper.ReplyMapper;

import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Service // 서비스 계층임을 스프링에 알립니다.
@RequiredArgsConstructor
@Log4j2
public class ReplyServiceImpl implements ReplyService {

    private final ReplyMapper replyMapper;

    @Override
    public Long register(ReplyDTO replyDTO) {
        log.info("register......" + replyDTO);

        replyMapper.insert(replyDTO);

        return replyDTO.getRno();
    }

    @Override
    public ReplyDTO read(Long rno) {
        log.info("read......" + rno);

        return replyMapper.read(rno);
    }

    @Override
    public void modify(ReplyDTO replyDTO) {
        log.info("modify......" + replyDTO);

        replyMapper.update(replyDTO);
    }

    @Override
    public void remove(Long rno) {
        log.info("remove......" + rno);

        replyMapper.delete(rno);
    }

    @Override
    public Object getList(Long bno, PageDTO pageDTO) {
        log.info("get Reply List of a Board " + bno);

        // 페이징 계산 (skip, size)
        int page = pageDTO.getPage();
        int size = pageDTO.getSize();
        int skip = (page - 1) * size;

        // 1. 댓글 목록 조회
        List<ReplyDTO> list = replyMapper.listOfBoard(bno, skip, size);

        // 2. 전체 댓글 수 조회
        int count = replyMapper.countOfBoard(bno);

        // 3. 목록과 개수를 DTO에 담아 반환
        return new ReplyPageDTO(count, list);
    }

    // 댓글 개수와 목록을 한 번에 전달하기 위한 DTO입니다.
    @lombok.Data
    @lombok.AllArgsConstructor
    public static class ReplyPageDTO {
        private int replyCnt;
        private List<ReplyDTO> list;
    }

}
