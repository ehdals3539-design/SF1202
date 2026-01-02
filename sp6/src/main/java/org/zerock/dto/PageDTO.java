package org.zerock.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data // 데이터를 다루는 편리한 도구 모음
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PageDTO {

    // 왜 필요한가요?
    // - 사용자가 요청한 페이지 번호를 저장해야 해요.
    private int page;
    // - 한 페이지에 몇 개씩 보여줄지 결정하기 위해 필요해요.
    private int size;
    // - 검색 조건(제목, 내용 등)을 저장해야 페이지를 넘겨도 검색이 유지돼요.
    private String type;
    // - 검색어 자체를 저장하기 위해 필요해요.
    private String keyword;

    // - 전체 데이터 개수를 알아야 전체 페이지 수를 계산할 수 있어서 필요해요.
    private int total;
    // - 하단 페이지 바의 시작 번호(1, 11, 21...)를 계산하기 위해 필요해요.
    private int start;
    // - 하단 페이지 바의 끝 번호(10, 20, 30...)를 계산하기 위해 필요해요.
    private int end;
    // - '이전' 페이지 묶음이 있는지 확인해서 '<' 버튼을 보여줄지 말지 결정하기 위해 필요해요.
    private boolean prev;
    // - '다음' 페이지 묶음이 있는지 확인해서 '>' 버튼을 보여줄지 말지 결정하기 위해 필요해요.
    private boolean next;

    // - '맨 끝' 버튼을 눌렀을 때 이동할 진짜 마지막 페이지 번호를 알기 위해 필요해요.
    private int lastPage;

    // 검색 조건 문자열("TC")을 배열(["T", "C"])로 변환합니다.
    // MyBatis 동적 쿼리에서 루프를 돌리기 위해 사용합니다.
    public String[] getTypes() {
        if (type == null || type.trim().length() == 0) {
            return null;
        }
        return type.split("");
    }

    // 페이지네이션 계산을 위한 특별한 생성자예요.
    // page: 현재 페이지, size: 보여줄 개수, total: 전체 개수
    public PageDTO(int page, int size, int total) {
        this.page = page;
        this.size = size;
        this.total = total;

        // 끝 페이지 계산 (10개씩 페이지 번호 표시)
        this.end = (int) (Math.ceil(page / 10.0)) * 10;

        // 시작 페이지 계산
        this.start = this.end - 9;

        // 실제 마지막 페이지
        int realEnd = (int) (Math.ceil((total * 1.0) / size));

        // 가장 마지막 페이지 번호를 저장해둬요.
        this.lastPage = realEnd;

        // 끝 페이지가 실제 마지막 페이지보다 크면 조정
        if (realEnd < this.end) {
            this.end = realEnd;
        }

        // 이전/다음 버튼 표시 여부
        this.prev = this.start > 1;
        this.next = this.end < realEnd;
    }

    // 왜 필요한가요?
    // - DB에 "몇 번째 데이터부터 가져와!"라고 말해줘야(OFFSET) 하는데,
    // 페이지 번호(1, 2...)와 DB의 시작 위치(0, 10...)는 다르기 때문에 변환해주는 계산이 필요해요.
    public int getOffset() {
        return (page - 1) * size;
    }
}
