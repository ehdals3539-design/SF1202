<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <%@ include file="/WEB-INF/views/includes/header.jsp" %>

      <div class="row justify-content-center">
        <div class="col-lg-10">
          <div class="card shadow mb-4 border-warning">
            <div class="card-header py-3 bg-warning text-dark">
              <h6 class="m-0 font-weight-bold">✏️ 게시글 수정</h6>
            </div>

            <div class="card-body">
              <!-- 게시글 수정 폼 -->
              <form action="/board/modify" method="post">
                <!-- 수정 대상 식별을 위한 히든값 -->
                <input type="hidden" name="bno" value="${board.bno}">

                <div class="mb-3">
                  <label class="form-label">번호</label>
                  <input type="text" class="form-control" value="${board.bno}" readonly>
                </div>

                <div class="mb-3">
                  <label class="form-label">제목</label>
                  <input type="text" class="form-control" name="title" value="${board.title}" required>
                </div>

                <div class="mb-3">
                  <label class="form-label">내용</label>
                  <textarea class="form-control" name="content" rows="10" required>${board.content}</textarea>
                </div>

                <div class="mb-3">
                  <label class="form-label">작성자</label>
                  <input type="text" class="form-control" value="${board.writer}" readonly>
                </div>

                <div class="row">
                  <div class="col-md-6 mb-3">
                    <label class="form-label">작성일</label>
                    <input type="text" class="form-control" value="${board.regDate}" readonly>
                  </div>
                  <div class="col-md-6 mb-3">
                    <label class="form-label">조회수</label>
                    <input type="text" class="form-control" value="${board.viewCount}" readonly>
                  </div>
                </div>

                <div class="d-flex justify-content-between mt-4">
                  <a href="/board/read?bno=${board.bno}&page=${param.page}" class="btn btn-secondary">취소</a>
                  <div>
                    <button type="submit" class="btn btn-primary">수정</button>
                    <button type="button" class="btn btn-danger deleteBtn">삭제</button>
                  </div>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>

      <!-- 삭제 확인 폼 -->
      <form id="deleteForm" action="/board/delete" method="post">
        <input type="hidden" name="bno" value="${board.bno}">
      </form>

      <script type="text/javascript">
        // 삭제 버튼을 누르면 정말 삭제할지 물어봐요.
        document.querySelector('.deleteBtn').addEventListener('click', function () {
          if (confirm('정말 삭제하시겠습니까?')) {
            // '네'라고 하면 삭제 폼(deleteForm)을 제출해요.
            document.getElementById('deleteForm').submit();
          }
        });
      </script>

      <%@ include file="/WEB-INF/views/includes/footer.jsp" %>