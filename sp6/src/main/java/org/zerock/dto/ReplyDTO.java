package org.zerock.dto;

import java.time.LocalDateTime;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data // 데이터 관리에 필요한 필수 메서드(Getter/Setter 등)를 자동 생성합니다.
@Builder // 객체 생성을 명확하게 하기 위해 사용합니다.
@AllArgsConstructor // 모든 필드를 초기화하는 생성자입니다.
@NoArgsConstructor // 기본 생성자입니다.
public class ReplyDTO {

    // 왜 필요한가요?
    // - 댓글 하나하나를 구분해야 수정하거나 삭제할 수 있어요.
    private Long rno;
    // - 이 댓글이 '어떤 게시글'에 달린 건지 연결고리가 필요해요. 이게 없으면 떠돌이 댓글이 돼요.
    private Long bno;
    // - 댓글 내용을 저장해야 화면에 보여줄 수 있어요.
    private String replyText;
    // - 누가 쓴 댓글인지 표시하기 위해 필요해요.
    private String replyer;
    // - 댓글이 달린 순서대로 보여주거나, 언제 작성됐는지 알려주기 위해 필요해요.
    private LocalDateTime replyDate;
    // - 댓글을 수정한 시간을 기록하기 위해 필요해요.
    private LocalDateTime updateDate;
    // - 댓글을 삭제할 때 진짜 지우지 않고 '삭제됨' 표시만 하기 위해 필요해요. (Soft Delete)
    private boolean delFlag;
}
