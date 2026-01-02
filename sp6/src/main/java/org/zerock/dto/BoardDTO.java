package org.zerock.dto;

import java.time.LocalDateTime;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data // Getter, Setter, toString 등을 자동으로 생성해주는 라이브러리입니다.
@ToString // 객체의 데이터를 로그로 출력해보기 위해 사용합니다.
@AllArgsConstructor // 모든 필드 값을 한 번에 초기화하기 위해 사용합니다.
@NoArgsConstructor // 파라미터가 없는 기본 생성자를 만들기 위해 사용합니다.
@Builder // 복잡한 객체를 안전하고 편하게 생성하기 위해 사용합니다.
public class BoardDTO {

	// 왜 필요한가요?
	// - 게시글 하나를 고유하게 식별해야 수정이나 삭제를 할 수 있어서 필요해요. 타입이 Long인 이유는 숫자가 21억을 넘을 수도 있어서
	// 그래요.
	private Long bno;
	// - 제목은 게시판에서 가장 먼저 보여주는 정보라서 필요해요.
	private String title;
	// - 누가 썼는지 알아야 하니까 필요해요.
	private String writer;
	// - 게시글의 본문을 저장하기 위해 필요해요.
	private String content;
	// - 언제 등록됐는지 알아야 최신순으로 정렬할 수 있어서 필요해요.
	private LocalDateTime regDate;
	// - 글이 수정되었다면 언제 수정됐는지 사용자에게 알려주기 위해 필요해요.
	private LocalDateTime updateDate;
	// - 실제로 데이터를 삭제하는 대신 '삭제된 상태'라고 표시만 남겨두기 위해 필요해요. (Soft Delete)
	private boolean delFlag;
	// - 인기 있는 글을 알 수 있게 조회수를 기록해야 해서 필요해요.
	private int viewCount;
	// - 글 목록에서 댓글이 몇 개 달렸는지 한눈에 보여주기 위해 필요해요.
	private int replyCount;

}
