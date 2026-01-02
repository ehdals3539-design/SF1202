<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
		<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

			<%@ include file="/WEB-INF/views/includes/header.jsp" %>

				<div class="row justify-content-center">
					<div class="col-lg-12">
						<div class="card shadow mb-4">
							<div class="card-header py-3 d-flex justify-content-between align-items-center">
								<h6 class="m-0 font-weight-bold text-primary">게시판 목록</h6>
								<a href="/board/register" class="btn btn-primary btn-sm">
									글쓰기
								</a>
							</div>

							<div class="card-body">


								<table class="table table-bordered" id="dataTable">
									<thead>
										<tr>
											<th style="width: 10%">번호</th>
											<th style="width: 45%">제목</th>
											<th style="width: 15%">작성자</th>
											<th style="width: 20%">작성일</th>
											<th style="width: 10%">조회수</th>
										</tr>
									</thead>
									<tbody class="tbody">
										<c:forEach var="board" items="${list}">
											<tr>
												<td>
													<c:out value="${board.bno}" />
												</td>
												<td>
													<a
														href="/board/read?bno=${board.bno}&page=${pageDTO.page}&size=${pageDTO.size}&type=${pageDTO.type}&keyword=${pageDTO.keyword}">
														<c:out value="${board.title}" /> <b>[
															<c:out value="${board.replyCount}" /> ]
														</b>
													</a>
												</td>
												<td>
													<c:out value="${board.writer}" />
												</td>
												<td>${fn:substring(board.regDate, 0, 10)}</td>
												<td>
													<c:out value="${board.viewCount}" />
												</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>

								<!-- 페이징 처리 -->
								<div class="d-flex justify-content-center">
									<ul class="pagination">

										<!-- 맨 처음 페이지로 이동하는 버튼이에요 (<<) -->
										<c:if test="${pageDTO.page > 1}">
											<li class="page-item">
												<a class="page-link" href="1" tabindex="-1">&laquo;</a>
											</li>
										</c:if>

										<c:if test="${pageDTO.prev}">
											<li class="page-item">
												<a class="page-link" href="${pageDTO.start - 1}" tabindex="-1">←</a>
											</li>
										</c:if>

										<c:forEach var="num" begin="${pageDTO.start}" end="${pageDTO.end}">
											<li class="page-item ${pageDTO.page == num ? 'active' : ''}">
												<a class="page-link" href="${num}">${num}</a>
											</li>
										</c:forEach>

										<c:if test="${pageDTO.next}">
											<li class="page-item">
												<a class="page-link" href="${pageDTO.end + 1}">→</a>
											</li>
										</c:if>

										<!-- 맨 끝 페이지로 이동하는 버튼이에요 (>>) -->
										<c:if test="${pageDTO.page < pageDTO.lastPage}">
											<li class="page-item">
												<a class="page-link" href="${pageDTO.lastPage}">&raquo;</a>
											</li>
										</c:if>

									</ul>
								</div>
								<!-- end 페이징 처리 -->

								<!-- 검색 -->
								<div class="row mt-4">
									<div class="col-md-12">
										<div class="input-group justify-content-center">
											<select class="form-select" id="searchType" style="max-width: 150px;">
												<option value="T" ${pageDTO.type=='T' ? 'selected' : '' }>제목</option>
												<option value="C" ${pageDTO.type=='C' ? 'selected' : '' }>내용</option>
												<option value="W" ${pageDTO.type=='W' ? 'selected' : '' }>작성자</option>
												<option value="TC" ${pageDTO.type=='TC' ? 'selected' : '' }>제목+내용
												</option>
												<option value="TW" ${pageDTO.type=='TW' ? 'selected' : '' }>제목+작성자
												</option>
												<option value="TCW" ${pageDTO.type=='TCW' ? 'selected' : '' }>제목+내용+작성자
												</option>

											</select>
											<input type="text" class="form-control" id="searchKeyword"
												value="${pageDTO.keyword}" style="max-width: 300px;">
											<!-- Width adjustment for bottom look -->
											<button class="btn btn-primary" id="searchBtn">검색</button>
										</div>
									</div>
								</div>
								<!-- end 검색 -->
							</div>
						</div>
					</div>
				</div>

				<!-- 알림 모달 -->
				<div class="modal" tabindex="-1" id="myModal">
					<div class="modal-dialog">
						<div class="modal-content">
							<div class="modal-header">
								<h5 class="modal-title">알림</h5>
								<button type="button" class="btn-close" data-bs-dismiss="modal"
									aria-label="Close"></button>
							</div>
							<div class="modal-body">
								<p id="modalMessage"></p>
							</div>
							<div class="modal-footer">
								<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">닫기</button>
							</div>
						</div>
					</div>
				</div>

				<script type="text/javascript" defer="defer">
					const result = '${result}'

					console.log("result :" + result);

					const myModal = new bootstrap.Modal(document.getElementById('myModal'));

					if (result) {
						let message = '';
						if (result === 'deleted') {
							message = '게시글이 삭제되었습니다.';
						} else if (result === 'modify') {
							message = '게시글이 수정되었습니다.';
						} else {
							message = result + '번 글이 등록되었습니다.';
						}
						document.getElementById('modalMessage').innerText = message;
						myModal.show();
					}

					// 검색 버튼을 누르면 이 함수가 실행돼요.
					document.getElementById("searchBtn").addEventListener("click", (e) => {
						const type = document.getElementById("searchType").value;
						const keyword = document.getElementById("searchKeyword").value;

						// 검색 실행. 조건과 검색어를 포함해 1페이지로 이동합니다.
						self.location = `/board/list?page=1&size=${pageDTO.size}&type=\${type}&keyword=\${keyword}`;
					});

					// 페이지 번호를 누르면 이 함수가 실행돼요.
					const pagingDiv = document.querySelector(".pagination");
					pagingDiv.addEventListener("click", (e) => {

						// 기본 이동 동작 막기 (AJAX나 스크립트 처리를 위해)
						e.preventDefault();
						// 이벤트 전파 중단
						e.stopPropagation();

						const target = e.target;

						// A 태그(링크)가 아니면 무시해요.
						if (target.tagName !== 'A') {
							return;
						}

						const targetPage = target.getAttribute("href");
						const targetSize = '${ pageDTO.size }' || 10;
						const targetType = '${pageDTO.type}' || '';
						const targetKeyword = '${pageDTO.keyword}' || '';

						// 선택한 페이지로 이동해요. 검색 조건도 같이 가져가요.
						self.location = `/board/list?page=\${targetPage}&size=\${targetSize}&type=\${targetType}&keyword=\${targetKeyword}`;

					}, false);
				</script>

				<%@ include file="/WEB-INF/views/includes/footer.jsp" %>