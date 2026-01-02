package org.zerock.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.zerock.dto.BoardDTO;
import org.zerock.dto.PageDTO;
import org.zerock.mapper.BoardMapper;

import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Service // 이 클래스가 비즈니스 로직을 담당하는 Service임을 스프링에 등록합니다.
@Log4j2 // 로그 출력을 위해 사용합니다.
@RequiredArgsConstructor // 생성자 주입을 자동으로 처리합니다.
@Transactional // 메서드 실행 중 에러가 발생하면 롤백하여 데이터 무결성을 보장합니다.
public class BoardServiceImpl implements BoardService {

    // DB 처리를 위임할 Mapper
    private final BoardMapper boardMapper;

    @Override
    public List<BoardDTO> getList(PageDTO pageDTO) {
        log.info("getList with page: " + pageDTO.getPage());
        // Mapper에게 조건에 맞는 목록을 가져오라고 시킵니다.
        return boardMapper.getList(pageDTO);
    }

    @Override
    public int getTotalCount(PageDTO pageDTO) {
        return boardMapper.getTotalCount(pageDTO);
    }

    @Override
    public BoardDTO getOne(Long bno) {
        log.info("getOne: " + bno);
        // - 상세 조회뿐만 아니라 조회수도 1 올려야 해서, 두 가지 일을 같이 처리해요.
        // - 조회수를 먼저 올리고, 그 다음 글을 가져옵니다.
        boardMapper.incrementViewCount(bno);
        return boardMapper.getOne(bno);
    }

    @Override
    public BoardDTO getOneWithoutViewCount(Long bno) {
        log.info("getOneWithoutViewCount: " + bno);
        return boardMapper.getOne(bno);
    }

    @Override
    public int register(BoardDTO board) {
        log.info("register: " + board);
        return boardMapper.insert(board);
    }

    @Override
    public int modify(BoardDTO board) {
        log.info("modify: " + board);
        return boardMapper.update(board);
    }

    @Override
    public int remove(Long bno) {
        log.info("remove: " + bno);
        return boardMapper.delete(bno);
    }
}
