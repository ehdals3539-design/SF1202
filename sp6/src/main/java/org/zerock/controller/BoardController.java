package org.zerock.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.zerock.dto.BoardDTO;
import org.zerock.dto.PageDTO;
import org.zerock.service.BoardService;

import lombok.RequiredArgsConstructor;
import lombok.extern.log4j.Log4j2;

@Controller // 웹 요청을 처리하는 컨트롤러입니다.
@RequestMapping("/board") // "/board" 경로로 들어오는 요청을 처리합니다.
@Log4j2
@RequiredArgsConstructor
public class BoardController {

    private final BoardService boardService;

    // 게시글 목록 페이지. 페이징 및 검색 기능을 처리합니다.
    // page: 페이지 번호, size: 페이지 크기, type: 검색 타입, keyword: 검색어
    @GetMapping("/list")
    public String list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) String type,
            @RequestParam(required = false) String keyword,
            Model model) {

        log.info("list page: " + page + " type: " + type + " keyword: " + keyword);

        // 검색 조건 설정을 위한 DTO 생성
        PageDTO reqDTO = PageDTO.builder().page(page).size(size).type(type).keyword(keyword).build();

        // 전체 게시글 수 조회
        int total = boardService.getTotalCount(reqDTO);

        // 페이지 정보 생성
        PageDTO pageDTO = new PageDTO(page, size, total);
        pageDTO.setType(type);
        pageDTO.setKeyword(keyword);

        // 게시글 목록 조회
        List<BoardDTO> list = boardService.getList(pageDTO);

        model.addAttribute("list", list);
        model.addAttribute("pageDTO", pageDTO);

        return "board/list";
    }

    // 글 상세 조회 페이지. bno에 해당하는 글을 보여줍니다.
    @GetMapping("/read")
    public String read(@RequestParam Long bno,
            @RequestParam(defaultValue = "false") boolean skipViewCount,
            Model model) {
        log.info("read bno: " + bno);

        BoardDTO board;
        if (skipViewCount) {
            board = boardService.getOneWithoutViewCount(bno);
        } else {
            board = boardService.getOne(bno);
        }
        model.addAttribute("board", board);

        return "board/read";
    }

    // 글 등록 화면(폼)으로 이동합니다.
    @GetMapping("/register")
    public String registerForm() {
        return "board/register";
    }

    // 글 등록 처리. 입력받은 정보를 저장하고 목록으로 이동합니다.
    @PostMapping("/register")
    public String register(BoardDTO board, RedirectAttributes rttr) {
        log.info("register: " + board);

        boardService.register(board);
        rttr.addFlashAttribute("result", board.getBno());

        return "redirect:/board/list";
    }

    // 글 수정 화면으로 이동. 기존 데이터를 채워서 보여줍니다.
    @GetMapping("/modify")
    public String modifyForm(@RequestParam Long bno, Model model) {
        log.info("modify form bno: " + bno);

        BoardDTO board = boardService.getOneWithoutViewCount(bno);
        model.addAttribute("board", board);

        return "board/modify";
    }

    // 글 수정 처리. 변경된 내용을 저장하고 읽기 화면으로 이동합니다.
    @PostMapping("/modify")
    public String modify(BoardDTO board, RedirectAttributes rttr) {
        log.info("modify: " + board);

        boardService.modify(board);
        rttr.addFlashAttribute("result", "modified");

        return "redirect:/board/read?bno=" + board.getBno() + "&skipViewCount=true";
    }

    // 글 삭제 처리.
    @PostMapping("/delete")
    public String delete(@RequestParam Long bno, RedirectAttributes rttr) {
        log.info("delete bno: " + bno);

        boardService.remove(bno);
        rttr.addFlashAttribute("result", "deleted");

        return "redirect:/board/list";
    }
}
