<%-- 学生登録JSP --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<c:import url="/common/base.jsp">
	<c:param name="title">
		得点管理システム
	</c:param>

	<c:param name="scripts"></c:param>

	<c:param name="content">
		<section class="me-4">

			<h2 class="h3 mb-4">学生情報登録</h2>

			<form action="StudentCreateExecute.action" method="post">

				<!-- 入学年度 -->
				<div class="row mb-3">
					<div class="col-2">
						<label>入学年度</label>
					</div>
					<div class="col-4">
						<select name="ent_year" class="form-select">
							<option value="">--------</option>
							<c:forEach var="year" items="${ent_year_set}">
								<option value="${year}" <c:if test="${year == ent_year}">selected</c:if>>
									${year}
								</option>
							</c:forEach>
						</select>
					</div>
				</div>

				<!-- 学生番号 -->
				<div class="row mb-3">
					<div class="col-2">
						<label>学生番号</label>
					</div>
					<div class="col-4">
						<input type="text" name="no"
							class="form-control"
							placeholder="学生番号を入力してください"
							value="${no}" maxlength="10">
					</div>
				</div>

				<!-- 氏名 -->
				<div class="row mb-3">
					<div class="col-2">
						<label>氏名</label>
					</div>
					<div class="col-4">
						<input type="text" name="name"
							class="form-control"
							placeholder="氏名を入力してください"
							value="${name}" maxlength="30">
					</div>
				</div>

				<!-- クラス -->
				<div class="row mb-3">
					<div class="col-2">
						<label>クラス</label>
					</div>
					<div class="col-4">
						<select name="class_num" class="form-select">
							<option value="">--------</option>
							<c:forEach var="num" items="${class_num_set}">
								<option value="${num}" <c:if test="${num == class_num}">selected</c:if>>
									${num}
								</option>
							</c:forEach>
						</select>
					</div>
				</div>

				<!-- ボタン -->
				<div class="row mt-4">
					<div class="col-2"></div>
					<div class="col-4">
						<button type="submit" class="btn btn-secondary">
							登録して終了
						</button>
					</div>
				</div>

			</form>

			<div class="mt-3">
				<a href="StudentList.action">戻る</a>
			</div>

		</section>
	</c:param>
</c:import>