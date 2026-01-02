<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

		<%@ include file="/WEB-INF/views/includes/header.jsp" %>

			<div class="row justify-content-center">
				<div class="col-lg-10">
					<div class="card shadow mb-4">
						<div class="card-header py-3">
							<h6 class="m-0 font-weight-bold text-primary">게시글 등록</h6>
						</div>

						<div class="card-body">
							<!-- 게시글 등록 폼 -->
							<form action="/board/register" method="post">
								<div class="mb-3">
									<label class="form-label">제목</label>
									<input type="text" class="form-control" name="title" required>
								</div>

								<div class="mb-3">
									<label class="form-label">내용</label>
									<textarea class="form-control" name="content" rows="10" required></textarea>
								</div>

								<div class="mb-3">
									<label class="form-label">작성자</label>
									<input type="text" class="form-control" name="writer" required>
								</div>

								<div class="d-flex justify-content-between mt-4">
									<a href="/board/list" class="btn btn-secondary">취소</a>
									<button type="submit" class="btn btn-primary">등록</button>
								</div>
							</form>
						</div>
					</div>
				</div>
			</div>

			<%@ include file="/WEB-INF/views/includes/footer.jsp" %>