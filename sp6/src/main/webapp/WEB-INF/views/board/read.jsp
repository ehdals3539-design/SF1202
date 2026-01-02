<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <%@ include file="/WEB-INF/views/includes/header.jsp" %>

      <div class="row justify-content-center">
        <div class="col-lg-10">
          <div class="card shadow mb-4">
            <div class="card-header py-3">
              <h6 class="m-0 font-weight-bold text-primary">게시글 상세보기</h6>
            </div>

            <div class="card-body">
              <div class="mb-3">
                <label class="form-label">번호</label>
                <input type="text" class="form-control" value="${board.bno}" readonly>
              </div>

              <div class="mb-3">
                <label class="form-label">제목</label>
                <input type="text" class="form-control" value="${board.title}" readonly>
              </div>

              <div class="mb-3">
                <label class="form-label">내용</label>
                <textarea class="form-control" rows="10" readonly>${board.content}</textarea>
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
                <a href="/board/list?page=${param.page}" class="btn btn-secondary">목록</a>
                <div>
                  <a href="/board/modify?bno=${board.bno}&page=${param.page}" class="btn btn-warning">수정</a>
                  <button type="button" class="btn btn-danger deleteBtn">삭제</button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- 댓글 영역 -->
      <div class="row justify-content-center mt-3">
        <div class="col-lg-10">
          <div class="card shadow mb-4">
            <div class="card-header py-3 d-flex justify-content-between align-items-center">
              <h6 class="m-0 font-weight-bold text-primary">댓글</h6>
              <button id="addReplyBtn" class="btn btn-primary btn-sm">댓글 작성</button>
            </div>
            <div class="card-body">
              <ul class="list-group list-group-flush" id="replyUL">
                <!-- 댓글 리스트가 여기에 들어감 -->
              </ul>
              <!-- 댓글 페이징 -->
              <div class="card-footer" id="replyPaging"></div>
            </div>
          </div>
        </div>
      </div>

      <!-- 삭제 확인 폼 -->
      <form id="deleteForm" action="/board/delete" method="post">
        <input type="hidden" name="bno" value="${board.bno}">
      </form>

      <!-- 알림 모달 -->
      <div class="modal" tabindex="-1" id="myModal">
        <div class="modal-dialog">
          <div class="modal-content">
            <div class="modal-header">
              <h5 class="modal-title">알림</h5>
              <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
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

      <!-- 댓글 모달 -->
      <div class="modal fade" id="replyModal" tabindex="-1" role="dialog" aria-labelledby="replyModalLabel"
        aria-hidden="true">
        <div class="modal-dialog" role="document">
          <div class="modal-content">
            <div class="modal-header">
              <h5 class="modal-title" id="replyModalLabel">댓글 작업</h5>
              <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
              <div class="form-group mb-3">
                <label>댓글 내용</label>
                <input class="form-control" name='replyText' value='New Reply!!!!'>
              </div>
              <div class="form-group mb-3">
                <label>작성자</label>
                <input class="form-control" name='replyer' value='replyer' readonly>
              </div>
            </div>
            <div class="modal-footer">
              <button id='modalModBtn' type="button" class="btn btn-warning">수정</button>
              <button id='modalRemoveBtn' type="button" class="btn btn-danger">삭제</button>
              <button id='modalRegisterBtn' type="button" class="btn btn-primary">등록</button>
              <button id='modalCloseBtn' type="button" class="btn btn-secondary" data-bs-dismiss="modal">닫기</button>
            </div>
          </div>
        </div>
      </div>

      <script type="text/javascript">
        // 삭제 버튼 클릭 이벤트
        document.querySelector('.deleteBtn').addEventListener('click', function () {
          if (confirm('정말 삭제하시겠습니까?')) {
            document.getElementById('deleteForm').submit();
          }
        });

        // 수정 완료 알림
        const result = '${result}';
        if (result === 'modified') {
          const myModal = new bootstrap.Modal(document.getElementById('myModal'));
          document.getElementById('modalMessage').innerText = '게시글이 수정되었습니다.';
          myModal.show();
        }

        // 댓글 처리 모듈 (API 호출 담당).
        const replyService = (function () {

          // 댓글을 추가하는 기능이에요.
          function add(reply, callback, error) {
            console.log("add reply...............");

            // 왜 필요한가요? 화면을 새로고침하지 않고 댓글만 조용히 서버에 저장하기 위해 fetch(AJAX)를 사용해요.
            // JSON.stringify: 자바스크립트 데이터를 서버가 이해할 수 있는 문자열(JSON)로 바꾸기 위해 필요해요.
            method: 'post',
              body: JSON.stringify(reply), // 내용을 포장해서 보내요.
                headers: { 'Content-Type': 'application/json' }
          })
              .then(response => {
            if (response.ok) {
              // 성공하면 "성공했어!"라고 알려줘요.
              callback(response);
            } else {
              if (error) error(response);
            }
          })
          .catch(e => {
            if (error) error(e);
          });
          }

        // 댓글 목록을 가져오는 기능이에요.
        function getList(param, callback, error) {
          const bno = param.bno;
          const page = param.page || 1;

          // 왜 필요한가요? 댓글 목록은 한 번에 다 보여줄 수 없어서 페이지별로 끊어서 가져와야 하기 때문에 필요해요.
          fetch("/replies/pages/" + bno + "/" + page)
            .then(response => response.json())
            .then(data => {
              if (callback) {
                // 서버가 준 댓글 개수와 목록을 받아서 처리해요.
                callback(data.replyCnt, data.list);
              }
            })
            .catch(e => {
              if (error) error(e);
            });
        }

        // 댓글을 삭제하는 기능이에요.
        function remove(rno, callback, error) {
          fetch("/replies/" + rno, {
            method: 'delete'
          })
            .then(response => {
              if (response.ok) {
                if (callback) callback("success");
              } else {
                if (error) error(response);
              }
            })
            .catch(e => {
              if (error) error(e);
            });
        }

        function update(reply, callback, error) {
          console.log("RNO: " + reply.rno);

          fetch("/replies/" + reply.rno, {
            method: 'put',
            body: JSON.stringify(reply),
            headers: { 'Content-Type': 'application/json' }
          })
            .then(response => {
              if (response.ok) {
                if (callback) callback("success");
              } else {
                if (error) error(response);
              }
            })
            .catch(e => {
              if (error) error(e);
            });
        }

        function get(rno, callback, error) {
          fetch("/replies/" + rno)
            .then(response => response.json())
            .then(data => {
              if (callback) callback(data);
            })
            .catch(e => {
              if (error) error(e);
            });
        }

        // 왜 필요한가요?
        // - 서버에서 받은 날짜 데이터(TIMESTAMP)는 숫자로 되어 있어서 사람이 보기 힘들어요.
        // - "2024-05-01" 처럼 예쁘게 바꿔서 보여주기 위해 필요해요.
        function displayTime(timeValue) {
          const dateObj = new Date(timeValue);

          if (isNaN(dateObj.getTime())) {
            // 날짜 형식이 배열인 경우 처리 ([2024, 1, 2, ...])
            if (Array.isArray(timeValue)) {
              return timeValue[0] + "-" +
                (timeValue[1] < 10 ? '0' : '') + timeValue[1] + "-" +
                (timeValue[2] < 10 ? '0' : '') + timeValue[2];
            }
            return timeValue;
          }

          const year = dateObj.getFullYear();
          const month = dateObj.getMonth() + 1;
          const day = dateObj.getDate();

          return year + "-" + (month < 10 ? '0' : '') + month + "-" + (day < 10 ? '0' : '') + day;
        }

        return {
          add: add,
          getList: getList,
          remove: remove,
          update: update,
          get: get,
          displayTime: displayTime
        };
        }) ();

        /*
         * Reply UI Logic
         */
        document.addEventListener("DOMContentLoaded", function () {
          const bnoValue = '${board.bno}';
          const replyUL = document.getElementById("replyUL");
          const replyPaging = document.getElementById("replyPaging");

          let pageNum = 1;

          showList(1);

          function showList(page) {
            replyService.getList({ bno: bnoValue, page: page || 1 }, function (replyCnt, list) {

              console.log("replyCnt: " + replyCnt);
              console.log("list: " + list);

              if (page == -1) { // 마지막 페이지로 이동
                pageNum = Math.ceil(replyCnt / 10.0);
                showList(pageNum);
                return;
              }

              let str = "";
              if (!list || list.length === 0) {
                replyUL.innerHTML = "";
                return;
              }

              // 왜 필요한가요? 
              // - 받아온 댓글 데이터(list)를 HTML 태그(li)로 만들어서 화면에 끼워넣기 위해 필요해요.
              // - data-rno: 나중에 수정/삭제할 때 '몇 번 댓글'인지 알아야 해서 미리 숨겨둬요.
              str += `<li class='list-group-item d-flex justify-content-between align-items-center' data-rno='\${list[i].rno}'>
                    <div>
                      <div class='header'>
                        <strong class='primary-font'>\${list[i].replyer}</strong>
                        <small class='text-muted ml-2'>\${replyService.displayTime(list[i].replyDate)}</small>
                      </div>
                      <p>\${list[i].replyText}</p>
                    </div>
                  </li>`;
            }
              replyUL.innerHTML = str;

            // 페이징 출력
            showReplyPage(replyCnt);
          });
          }

        function showReplyPage(replyCnt) {

          let endNum = Math.ceil(pageNum / 10.0) * 10;
          let startNum = endNum - 9;

          const prev = startNum != 1;
          let next = false;

          if (endNum * 10 >= replyCnt) {
            endNum = Math.ceil(replyCnt / 10.0);
          }

          if (endNum * 10 < replyCnt) {
            next = true;
          }

          let str = "<ul class='pagination justify-content-center'>";

          if (prev) {
            str += `<li class='page-item'><a class='page-link' href='\${startNum - 1}'>Previous</a></li>`;
          }

          for (let i = startNum; i <= endNum; i++) {
            const active = pageNum == i ? "active" : "";
            str += `<li class='page-item \${active}'><a class='page-link' href='\${i}'>\${i}</a></li>`;
          }

          if (next) {
            str += `<li class='page-item'><a class='page-link' href='\${endNum + 1}'>Next</a></li>`;
          }

          str += "</ul>";

          console.log(str);

          replyPaging.innerHTML = str;
        }

        // 페이징 클릭 이벤트
        replyPaging.addEventListener("click", function (e) {
          e.preventDefault();
          const target = e.target;

          const href = target.getAttribute("href");

          console.log("page num: " + href);

          pageNum = href;
          showList(pageNum);
        });

        // 모달 관련 요소
        const replyModal = new bootstrap.Modal(document.getElementById('replyModal'));
        const modalInputReply = document.querySelector("input[name='replyText']");
        const modalInputReplyer = document.querySelector("input[name='replyer']");

        const modalModBtn = document.getElementById("modalModBtn");
        const modalRemoveBtn = document.getElementById("modalRemoveBtn");
        const modalRegisterBtn = document.getElementById("modalRegisterBtn");

        document.getElementById("addReplyBtn").addEventListener("click", function () {
          modalInputReply.value = "";
          modalInputReplyer.value = "";

          modalModBtn.style.display = "none";
          modalRemoveBtn.style.display = "none";
          modalRegisterBtn.style.display = "block";

          replyModal.show();
        });

        // 댓글 등록
        modalRegisterBtn.addEventListener("click", function () {
          const reply = {
            replyText: modalInputReply.value,
            replyer: modalInputReplyer.value,
            bno: bnoValue
          };

          replyService.add(reply, function (result) {
            alert("댓글이 등록되었습니다.");

            modalInputReply.value = "";
            modalInputReplyer.value = "";

            replyModal.hide();

            showList(1);
          });
        });

        // 댓글 클릭 (상세 보기 -> 수정/삭제)
        replyUL.addEventListener("click", function (e) {

          const target = e.target.closest("li");
          if (!target) return;

          const rno = target.getAttribute("data-rno");

          replyService.get(rno, function (reply) {
            modalInputReply.value = reply.replyText;
            modalInputReplyer.value = reply.replyer;
            modalInputReply.readOnly = false;

            document.getElementById("replyModal").setAttribute("data-rno", rno);

            modalModBtn.style.display = "block";
            modalRemoveBtn.style.display = "block";
            modalRegisterBtn.style.display = "none";

            replyModal.show();
          });
        });

        // 댓글 수정
        modalModBtn.addEventListener("click", function () {
          const rno = document.getElementById("replyModal").getAttribute("data-rno");

          const reply = {
            rno: rno,
            replyText: modalInputReply.value,
            bno: bnoValue
          };

          replyService.update(reply, function (result) {
            alert("댓글이 수정되었습니다.");
            replyModal.hide();
            showList(pageNum);
          });
        });

        // 댓글 삭제
        modalRemoveBtn.addEventListener("click", function () {
          const rno = document.getElementById("replyModal").getAttribute("data-rno");

          replyService.remove(rno, function (result) {
            alert("댓글이 삭제되었습니다.");
            replyModal.hide();
            showList(pageNum);
          });
        });
        });
      </script>

      <%@ include file="/WEB-INF/views/includes/footer.jsp" %>