package org.zerock.controller;

import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.zerock.dto.PageDTO;
import org.zerock.dto.ReplyDTO;
import org.zerock.service.ReplyService;

import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@RequestMapping("/replies")
@RestController // 왜 필요한가요? JSP 페이지가 아니라, 데이터(JSON)만 주고받아서 화면을 깜빡이지 않고 댓글을 처리하기 위해 필요해요.
@Log4j2
@RequiredArgsConstructor
public class ReplyController {

    private final ReplyService replyService;

    // 댓글 등록. JSON으로 데이터를 받아 DB에 저장합니다.
    @PostMapping(value = "/new", consumes = "application/json", produces = { MediaType.TEXT_PLAIN_VALUE })
    public ResponseEntity<String> create(@RequestBody ReplyDTO replyDTO) {

        log.info("ReplyDTO: " + replyDTO);

        Long rno = replyService.register(replyDTO);

        log.info("Reply RNO: " + rno);

        return rno != null ? new ResponseEntity<>("success", HttpStatus.OK)
                : new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
    }

    // 댓글 목록 조회. 특정 게시글의 댓글을 페이징하여 JSON으로 반환합니다.
    @GetMapping(value = "/pages/{bno}/{page}", produces = { MediaType.APPLICATION_JSON_VALUE })
    public ResponseEntity<Object> getList(
            @PathVariable("page") int page,
            @PathVariable("bno") Long bno) {

        log.info("getList...........");

        PageDTO pageDTO = PageDTO.builder().page(page).size(10).build();

        return new ResponseEntity<>(replyService.getList(bno, pageDTO), HttpStatus.OK);
    }

    // 댓글 단건 조회.
    @GetMapping(value = "/{rno}", produces = { MediaType.APPLICATION_JSON_VALUE })
    public ResponseEntity<ReplyDTO> get(@PathVariable("rno") Long rno) {

        log.info("get: " + rno);

        return new ResponseEntity<>(replyService.read(rno), HttpStatus.OK);
    }

    // 댓글 삭제.
    @DeleteMapping(value = "/{rno}", produces = { MediaType.TEXT_PLAIN_VALUE })
    public ResponseEntity<String> remove(@PathVariable("rno") Long rno) {

        log.info("remove: " + rno);

        replyService.remove(rno);

        return new ResponseEntity<>("success", HttpStatus.OK);
    }

    // 댓글 수정.
    @PutMapping(value = "/{rno}", consumes = "application/json", produces = { MediaType.TEXT_PLAIN_VALUE })
    public ResponseEntity<String> modify(
            @RequestBody ReplyDTO replyDTO,
            @PathVariable("rno") Long rno) {

        replyDTO.setRno(rno);

        log.info("rno: " + rno);
        log.info("modify: " + replyDTO);

        replyService.modify(replyDTO);

        return new ResponseEntity<>("success", HttpStatus.OK);
    }

}
