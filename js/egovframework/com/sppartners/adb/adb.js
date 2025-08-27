var util = {
	treeId : 'INTERNAL',

	/**
	 * 트리 생성
	 * @param treeId
	 * @param html
	 */
	createTree : function(treeId, html) {
		this.treeId = treeId;

		$('.jstreeWrap').html(''); // 초기화.

		var treeHtml = $.templates("#jstree").render(html);
		$jstreeWrap.html(treeHtml);
		$('#jstree').jstree({
			core : {
				check_callback: true
			},
			types : {
				'default' : {icon : 'jstree-default-small jstree-folder'},
				'user_' : {icon : ctx+'/js/jstree/themes/default/defaul-offline-icon.png'},
				'dept' : {icon : 'jstree-default-small jstree-folder'},
				'user' : {icon : ctx+'/js/jstree/themes/default/defaul-online-icon.png'}
			},
			plugins : ['types', 'search', 'dnd']
		});

		/* 검색 */
		var to = false;
		$('#searchNode').keyup(function () {
			if(to) { clearTimeout(to); }
			to = setTimeout(function () {
				var v = $('#searchNode').val();
				$('#jstree').jstree(true).search(v);
			}, 250);
		});

		// 이벤트
		util.createTreeEvent();

		var $tree = $('#jstree').jstree(true);
		// 모두펼침
		$tree.open_all();

		// 본인 사용자 정보 보기
		$tree.select_node(esntlId);
	},

	/**
	 * 트리 이벤트 설정
	 */
	createTreeEvent : function() {
		var $jstree = $('#jstree');

		/* 노드를 선택할 때마다 */
		$jstree.on('select_node.jstree', function(e, data) {
			var node = data.node;
			var nodeId = node.id;

			if ('root' == nodeId) {return false;}
			var data = util.loadNode();
			util.setInternalViewTmpl(data);

			// 권한에 따른 버튼 보이기.
			if (util.treeId == 'INTERNAL') {
				
				//수정
				if (author.indexOf('A') > -1 || author.indexOf('D') > -1 || nodeId == esntlId) {
					$('.topbtngroup .fl .update').show();
				} else {
					$('.topbtngroup .fl .update').hide();
				}
				
				setTimeout(function() {
					// 겸직
					if (author.indexOf('A') > -1 || author.indexOf('D') > -1) {
						$('.bottombtngroup .fr .cts').show();
					} else {
						$('.bottombtngroup .fr .cts').hide();
					}
				}, 800);
			}
		});

		/* 노드를 이동할 때마다 */
		$jstree.on('move_node.jstree', function(e, data) {
			
			if (author.indexOf('A') < 0) {
				$jstree.jstree(true).refresh();
				return false;
			}
			
			var nodeId = data.node.id;
			var parentId = data.parent;
			var seq = data.position;
			var nodeType = $jstree.jstree(true).get_type(nodeId);
			var parentNodeType = $jstree.jstree(true).get_type(parentId);

			if (nodeType == 'user_') {
				$jstree.jstree(true).refresh();
				alert('겸직은 이동할 수 없습니다.');
				return false;
			}

			// 사용자 하위에는 부서 혹은 사용자가 올 수 없도록.
			if (parentNodeType != 'dept' || parentId == '#') {
				$jstree.jstree(true).refresh();
				alert('부서에서만 사용자와 부서를 추가할 수 있습니다.');
				return false;
			}

			var param = 'nodeId=' + nodeId;
			param += '&parentId=' + parentId;
			param += '&seq=' + seq;
			param += '&nodeType=' + nodeType;
			$.post(ctx+'/sppartners/adb/moveAdbTree.do', param, function(data) {
			});
		});
	},

	/**
	 * 노드 정보 조회
	 * @returns data
	 */
	loadNode : function() {
		var $tree = $('#jstree').jstree(true);
		var selectedId = $tree.get_selected();

		if ('root' ==  selectedId) { return false; }
		var url = ctx+'/sppartners/adb/selectAdbTree.do';
		var param = 'nodeId=' + selectedId;
		var result = '';
		$.ajax({
			url : url,
			data : param,
			async: false,
			success : function(data) {
				result = data;
			}
		});
		return result;
	},

	/**
	 * 트리 목록 조회
	 * @param treeId
	 */
	selectTreeList : function(treeId) {
		var url = ctx+'/sppartners/adb/selectAdbTreeListString.do';
		var param = 'treeId=' + treeId;
		$.post(url, param, function(data) {
			var html = {'jstree' : data};
			util.createTree(treeId, html);
		});
	},

	/**
	 * 트리 노드 저장
	 */
	saveNode : function() {
		var treeId = this.treeId;
		var nodeType = $('[name=nodeType]:checked').val();
		if ('INTERNAL' == treeId) {
			if ('dept' == nodeType) {
				this.saveDept();
			} else if ('user' == nodeType) {
				this.saveUser();
			}
		} else if ('EXTERNAL' == treeId) {
			
		} else if ('PERSONAL' == treeId) {
			this.saveNcrd();
		}
	},

	/**
	 * 트리 노드 생성
	 */
	createNode : function() {
		var $tree = $('#jstree').jstree(true);
		var nodeType = $tree.get_type($tree.get_selected());
		if ('user' == nodeType) {
			alert('부서에서만 사용자와 부서를 추가할 수 있습니다.');
			return false;
		}

		var treeId = this.treeId;
		if ('INTERNAL' == treeId) {
			this.setInternalCreateTmpl('dept');
		} else if ('EXTERNAL' == treeId) {
			
		} else if ('PERSONAL' == treeId) {
			var $tree = $('#jstree').jstree(true);
			var selectedId = $tree.get_selected();
			if ('root' == selectedId) {
				this.setNcrdCreateTmpl();
			} else {
				alert('하위 노드를 지원하지 않습니다.');
			}
		}
	},

	/**
	 * 선택한 노드 수정
	 */
	updateNode : function() {
		var data = this.loadNode();
		this.setInternalUpdateTmpl(data);
	},

	/**
	 * 선택한 노드 삭제
	 * @returns {Boolean}
	 */
	deleteNode : function() {
		var $tree = $('#jstree').jstree(true);
		var nodeId = $tree.get_selected();
		if ('root' == nodeId) {return false;}

		var node = $tree.get_node(nodeId);
		var param = '';
		param += 'nodeId=' + nodeId;
		param += '&parentId=' + node.parent;
		$.post(ctx+'/sppartners/adb/deleteAdbTree.do', param, function(data) {
			if ('success' == data) {
				$tree.delete_node(nodeId);
				alert('삭제하였습니다.');
			} else {
				alert(data);
			}
		});
	},

	/**
	 * 개인 사용자 저장
	 */
	saveNcrd : function() {
		var $tree = $('#jstree').jstree(true);
		var selectedId = $tree.get_selected();

		var $form = $('[name=adbNcrd]');
		var formData = this.toJsonData($form);
		var nm = formData.nm;
		var mode = formData.mode;
		var param = $form.serialize();
		if ('create' == mode) {
			$tree.create_node(
				selectedId,
				{text:nm},
				'last',
				function(node) {
					$tree.open_node($('#' + selectedId));
					var parentNode = $tree.get_node(node.parent);
					var seq = $.inArray(node.id, parentNode.children);
					param += '&parentOrgnztId=' + selectedId;
					param += '&nodeName=' + node.text;
					param += '&parentId=' + node.parent;
					param += '&depth=' + node.parents.length;
					param += '&seq=' + seq;
					param += '&nodeType=user';
					param += '&treeId=' + util.treeId;
					var url = ctx+'/sppartners/adb/insertAdbNcrd.do';
					$.post(url, param, function(data) {
						var fail = data.fail;
						if (fail != null && fail != '') {
							$tree.delete_node(node.id);
							alert(fail);
						} else {
							var result = JSON.parse(data.result);
							$tree.set_id($tree.get_node(node.id), result.nodeId);
							$tree.set_type($tree.get_node(node.id), result.nodeType);
							alert('저장하였습니다.');
							// 상세보기
							$tree.deselect_all();
							$tree.select_node(result.nodeId); 
						}
					});
				}
			);
		} else if ('update' == mode) {
			param += '&ncrdId=' + selectedId;
			param += '&nodeId=' + selectedId;
			param += '&nodeName=' + nm;
			var url = ctx+'/sppartners/adb/updateAdbNcrd.do';
			$.post(url, param, function(data) {
				var fail = data.fail;
				if (fail != null && fail != '') {
					alert(fail);
				} else {
					$tree.set_text($tree.get_node(selectedId), nm);
					alert('저장하였습니다.');
				}
				// 상세보기
				var adbNcrd = util.loadNode();
				util.setInternalViewTmpl(adbNcrd);
			});
		}
	},

	/**
	 * 내부 사용자 저장
	 * @returns
	 */
	saveUser : function() {
		var $tree = $('#jstree').jstree(true);
		var selectedId = $tree.get_selected();
		var $form = $('[name=adbUser]');
		var brthdyChk = $form.find('input[name="brthdy"]').val().replace(/-/gi,'');
		var encpnChk = $form.find('input[name="encpn"]').val().replace(/-/gi,'');
		if(encpnChk.length != 8){
			alert("입사일은 '2016-01-01' 형식으로 작성 하세요.");
			return;
		}
		if(brthdyChk.length != 8){
			alert("생년월일은 '2016-01-01' 형식으로 작성 하세요.");
			return;
		}
		$form.find('input[name="brthdy"]').val($form.find('input[name="brthdy"]').val().replace(/-/gi,''));
		$form.find('input[name="encpn"]').val($form.find('input[name="encpn"]').val().replace(/-/gi,''));
		var formData = this.toJsonData($form);
		var userNm = formData.userNm;
		var mode = formData.mode;
		var param = $form.serialize();
		if ('create' == mode) {
			$tree.create_node(
				selectedId,
				{text:userNm},
				'last',
				function(node) {
					$tree.open_node($('#' + selectedId));
					var parentNode = $tree.get_node(node.parent);
					var seq = $.inArray(node.id, parentNode.children);
					param += '&parentOrgnztId=' + selectedId;
					param += '&nodeName=' + node.text;
					param += '&parentId=' + node.parent;
					param += '&depth=' + node.parents.length;
					param += '&seq=' + seq;
					param += '&nodeType=user';
					param += '&treeId=' + util.treeId;
					param += '&systemMail=' + $('[name=emplyrId]').val() + '@' + domain;
					var url = ctx+'/sppartners/adb/insertAdbUser.do';
					
					$.post(url, param, function(data) {
						var fail = data.fail;
						if (fail != null && fail != '') {
							$tree.delete_node(node.id);
							alert(fail);
						} else {
							$('form[name=adbUser] input').val('');
							var result = JSON.parse(data.result);
							$tree.set_id($tree.get_node(node.id), result.nodeId);
							$tree.set_type($tree.get_node(node.id), result.nodeType);
							alert('저장하였습니다.');
							// 상세보기
							$tree.deselect_all();
							$tree.select_node(result.nodeId); 
						}
					});
					/*$.ajax({
						url: url,
						data: param,
						contentType : 'application/x-www-form-urlencoded; charset=UTF-8',
						dataType : 'json',
						type: 'POST',
						success: function(data) {
							var fail = data.fail;
							if (fail != null && fail != '') {
								$tree.delete_node(node.id);
								alert(fail);
							} else {
								$('form[name=adbUser] input').val('');
								var result = JSON.parse(data.result);
								$tree.set_id($tree.get_node(node.id), result.nodeId);
								$tree.set_type($tree.get_node(node.id), result.nodeType);
								alert('저장하였습니다.');
								// 상세보기
								$tree.deselect_all();
								$tree.select_node(result.nodeId); 
							}
						},
						beforeSend : function() {
							$('#loading').fadeIn();
						},
						complete : function() {
							$('#loading').fadeOut();
						},
						error : function(request, status, error) {
							alert('사용자 등록중 오류가 발생하였습니다.');
							//alert("code:" + request.status + "\n" + "message:" + request.responseText + "\n" + "error:" + error);
						}
					});*/
				}
			);
		} else if ('update' == mode) {
			param += '&esntlId=' + selectedId;
			param += '&nodeId=' + selectedId;
			param += '&nodeName=' + userNm;
			var url = ctx+'/sppartners/adb/updateAdbUser.do';
			$.post(url, param, function(data) {
				var fail = data.fail;
				if (fail != null && fail != '') {
					alert(fail);
				} else {
					$tree.set_text($tree.get_node(selectedId), userNm);
					alert('저장하였습니다.');
				}
				// 상세보기
				util.selectTreeList('INTERNAL');
				var adbUser = util.loadNode();
				util.setInternalViewTmpl(adbUser);
			});
		}
	},

	/**
	 * 내부 부서 저장
	 */
	saveDept : function() {
		var $tree = $('#jstree').jstree(true);
		var selectedId = $tree.get_selected();

		var $form = $('[name=adbDept]');
		var formData = this.toJsonData($form);
		var mode = formData.mode;
		var orgnztNm = formData.orgnztNm;
		var param = $form.serialize();
		if ('create' == mode) {
			$tree.create_node(
				selectedId,
				{text:orgnztNm},
				'last',
				function(node) {
					$tree.open_node($('#' + selectedId));
					var parentNode = $tree.get_node(node.parent);
					var seq = $.inArray(node.id, parentNode.children);
					param += '&parentOrgnztId=' + selectedId;
					param += '&nodeName=' + node.text;
					param += '&parentId=' + node.parent;
					param += '&depth=' + node.parents.length;
					param += '&seq=' + seq;
					param += '&nodeType=dept';
					param += '&treeId=' + util.treeId;
					var url = ctx+'/sppartners/adb/insertAdbDept.do';
					$.post(url, param, function(data) {
						var fail = data.fail;
						if (fail != null && fail != '') {
							$tree.delete_node(node.id);
							alert(fail);
						} else {
							$('form[name=adbDept] input').val('');
							var result = JSON.parse(data.result);
							$tree.set_id($tree.get_node(node.id), result.nodeId);
							$tree.set_type($tree.get_node(node.id), result.nodeType);
							alert('저장하였습니다.');
							// 상세보기
							$tree.deselect_all();
							$tree.select_node(result.nodeId); 
						}
					});
				}
			);
		} else if ('update' == mode) {
			param += '&orgnztId=' + selectedId;
			param += '&nodeId=' + selectedId;
			param += '&nodeName=' + orgnztNm;
			var url = ctx+'/sppartners/adb/updateAdbDept.do';
			$.post(url, param, function(data) {
				var fail = data.fail;
				if (fail != null && fail != '') {
					alert(fail);
				} else {
					$tree.set_text($tree.get_node(selectedId), orgnztNm);
					alert('저장하였습니다.');
				}
				// 상세보기
				var adbUser = util.loadNode();
				util.setInternalViewTmpl(adbUser);
			});
		}
	},

	/**
	 * form input 을 json 으로 바꾼다.
	 * @param $form
	 * @returns obj
	 */
	toJsonData : function($form) {
		var obj = {};
		var arr = $form.serializeArray();
		$.each(arr, function(n, data) {
			obj[data.name] = data.value;
		});
		return obj;
	},

	/**
	 * 개인 create 템플릿
	 */
	setNcrdCreateTmpl : function() {
		$render.html($.templates("#ncrdCreateTmpl").render());
	},

	/**
	 * 내부 create 템플릿
	 */
	setInternalCreateTmpl : function(nodeType) {
		if ('dept' == nodeType) {
			$render.html($.templates("#deptCreateTmpl").render());
		} else if ('user' == nodeType) {
			$.post(ctx+'/sppartners/adb/selectOrgnztInfo.do', function(data) {
				$render.html($.templates("#userCreateTmpl").render(data));
				// 부서 선택
				var selectedId = $('#jstree').jstree(true).get_selected();
				var selectSize = $('select[name=orgnztId] option').size();
				for (var i = 0; i < selectSize; i++) {
					var val = $('select[name=orgnztId] option').eq(i).val();
					if (selectedId == val) {
						$('select[name=orgnztId] option').eq(i).attr('selected', 'selected');
					} else {
						$('select[name=orgnztId] option').eq(i).attr('disabled', 'disabled');
					}
				}
				
				// 권한 체크박스.
				//관리자 체크시
				$('input:checkbox[value="A"]').click(function() {
					if($('input:checkbox[value="A"]').is(":checked")==true){
						$('input[name=author]:checkbox').each(function() {
							if(jQuery(this).val() != 'A'){
								jQuery(this).prop("disabled", true);
								jQuery(this).prop("checked", false);
							}
						});
					}
					if($('input:checkbox[value="A"]').is(":checked")==false){
						$("input[name=author]:checkbox").each(function() {
							jQuery(this).prop("disabled", false);
						});
					}
				});
				//게스트 체크시
				$('input:checkbox[value="H"]').click(function() {
					if($('input:checkbox[value="H"]').is(":checked")==true){
						$('input[name=author]:checkbox').each(function() {
							if(jQuery(this).val() != 'H'){
								jQuery(this).prop("disabled", true);
								jQuery(this).prop("checked", false);
							}
						});
					}
					if($('input:checkbox[value="H"]').is(":checked")==false){
						$("input[name=author]:checkbox").each(function() {
							jQuery(this).prop("disabled", false);
						});
					}
				});
				//인턴 체크시
				$('input:checkbox[value="G"]').click(function() {
					if($('input:checkbox[value="G"]').is(":checked")==true){
						$('input[name=author]:checkbox').each(function() {
							if(jQuery(this).val() != 'G'){
								jQuery(this).prop("disabled", true);
								jQuery(this).prop("checked", false);
							}
						});
					}
					if($('input:checkbox[value="G"]').is(":checked")==false){
						$("input[name=author]:checkbox").each(function() {
							jQuery(this).prop("disabled", false);
						});
					}
				});
				
				//전표관리자 체크시
				$('input:checkbox[value="O"]').click(function() {
					if($('input:checkbox[value="O"]').is(":checked")==true){					
						$("input[name=cubeId]").prop('disabled', false);
					}else if($('input:checkbox[value="O"]').is(":checked")==false){
						$("input[name=cubeId]").val("");
						$("input[name=cubeId]").prop('disabled', true);
					}
				});
			});
		}
	},

	/**
	 * 내부 update 템플릿
	 * @param data
	 */
	setInternalUpdateTmpl : function(data) {
		var treeId = this.treeId;
		var nodeType = data.nodeType;
		if ('INTERNAL' == treeId) {
			if ('dept' == nodeType) {
				$render.html($.templates("#deptUpdateTmpl").render(data));
			} else if ('user' == nodeType) {
				$.post(ctx+'/sppartners/adb/selectOrgnztInfo.do', function(result) {
					
					// 입사일 포멧 수정
					var tmpEncpn = data.encpn;
					tmpEncpn = tmpEncpn.substring(0, 4) + '-' + tmpEncpn.substring(4, 6) + '-' + tmpEncpn.substring(6, 8);
					data.encpn = tmpEncpn;
					
					// 생일 포멧 수정
					var tmpBrthday = data.brthdy;
					tmpBrthday = tmpBrthday.substring(0, 4) + '-' + tmpBrthday.substring(4, 6) + '-' + tmpBrthday.substring(6, 8);
					data.brthdy = tmpBrthday;
					
					// 부서
					var selectedOrgnztId = data.orgnztId;
					var arr = [];
					var orgnztId = '';
					$.each(result.orgntList, function(i, orgnt) {
						orgnztId = orgnt.orgnztId;
						if (selectedOrgnztId == orgnztId) {
							data.selectedOrgnztId = selectedOrgnztId;
							data.selectedOrgnztName = orgnt.orgnztNm;
						} else {
							arr.push(orgnt);
						}
					});
					data.orgntList = arr;

					// 직위
					arr = [];
					var selectedOfcpsId = data.ofcpsId;
					var selectedOfcpsNm = data.ofcpsNm;
					var ofcpsId = '';
					$.each(result.ofcpsList, function(i, ofcps) {
						ofcpsId = ofcps.code;
						if (selectedOfcpsId == ofcpsId) {
							data.selectedOfcpsId = ofcpsId;
							data.selectedOfcpsName = ofcps.codeNm;
						} else {
							arr.push(ofcps);
						}
					});
					data.ofcpsList = arr;

					// 직책
					arr = [];
					var selectedRspofcId = data.rspofcId;
					var selectedrspofcNm = data.rspofcNm;
					var rspofcId = '';
					$.each(result.rspofcList, function(i, ofcps) {
						rspofcId = ofcps.code;
						if (selectedRspofcId == rspofcId) {
							data.selectedRspofcId = rspofcId;
							data.selectedrspofcNm = ofcps.codeNm;
						} else {
							arr.push(ofcps);
						}
					});
					data.rspofcList = arr;
					
					// 권한
					data.authorList = result.authorList;

					$render.html($.templates("#userUpdateTmpl").render(data));
					
					// 권한 체크박스.
					if ($('[name=authorArr]').val() != null) {
						var authorArr = $('[name=authorArr]').val().split(',');
						$.each(authorArr, function(i, author) {
							$.each($('[name=author]'), function(j, auth) {
								if ($(this).val() == author) {
									$(this).prop('checked', true);
									if( $(this).val() == 'A' || $(this).val() == 'H' || $(this).val() == 'G' ) {
										$('[name=author]').not($(this)).prop('disabled', true);
									};
									
									//전표관리자 체크시
									if( $(this).val() == 'O' ) {
										$("input[name=cubeId]").prop('disabled', false);
									}
								}
							});
						});
					}
					//관리자 체크시
					$('input:checkbox[value="A"]').click(function() {
						if($('input:checkbox[value="A"]').is(":checked")==true){
							$('input[name=author]:checkbox').each(function() {
								if($(this).val() != 'A'){
									$(this).prop("disabled", true);
									$(this).prop("checked", false);
								}
							});
						}
						if($('input:checkbox[value="A"]').is(":checked")==false){
							$("input[name=author]:checkbox").each(function() {
								$(this).prop("disabled", false);
							});
						}
					});
					//게스트 체크시
					$('input:checkbox[value="H"]').click(function() {
						if($('input:checkbox[value="H"]').is(":checked")==true){
							$('input[name=author]:checkbox').each(function() {
								if($(this).val() != 'H'){
									$(this).prop("disabled", true);
									$(this).prop("checked", false);
								}
							});
						}
						if($('input:checkbox[value="H"]').is(":checked")==false){
							$("input[name=author]:checkbox").each(function() {
								$(this).prop("disabled", false);
							});
						}
					});
					//인턴 체크시
					$('input:checkbox[value="G"]').click(function() {
						if($('input:checkbox[value="G"]').is(":checked")==true){
							$('input[name=author]:checkbox').each(function() {
								if(jQuery(this).val() != 'G'){
									jQuery(this).prop("disabled", true);
									jQuery(this).prop("checked", false);
								}
							});
						}
						if($('input:checkbox[value="G"]').is(":checked")==false){
							$("input[name=author]:checkbox").each(function() {
								jQuery(this).prop("disabled", false);
							});
						}
					});
					
					//전표관리자 체크시
					$('input:checkbox[value="O"]').click(function() {
						if($('input:checkbox[value="O"]').is(":checked")==true){					
							$("input[name=cubeId]").prop('disabled', false);
						}else if($('input:checkbox[value="O"]').is(":checked")==false){
							$("input[name=cubeId]").val("");
							$("input[name=cubeId]").prop('disabled', true);
						}
					});

					if (author.indexOf('A') < 0) {
						/*$('[name=userNm]').prop('readonly', true);

						$('[name=orgnztId] option').prop('disabled', true);
						$('[name=orgnztId] option:selected').prop('disabled', false);
						
						$('[name=ofcpsId] option').prop('disabled', true);
						$('[name=ofcpsId] option:selected').prop('disabled', false);
						
						$('[name=rspofcId] option').prop('disabled', true);
						$('[name=rspofcId] option:selected').prop('disabled', false);
						$('#offcsImg').hide();*/
						
						$('select[name=orgnztId]').hide();
						$('select[name=ofcpsId]').hide();
						$('select[name=rspofcId]').hide();
						$('input[name="encpn"]').hide();
						
						$('#orgnztDiv').show();
						$('#ofcpsDiv').show();
						$('#rspofcDiv').show();
						$('#encpnDiv').show();
						
						$('#orgnztDiv').text($('[name=orgnztId] option:selected').text());
						$('#ofcpsDiv').text($('[name=ofcpsId] option:selected').text());
						$('#rspofcDiv').text($('[name=rspofcId] option:selected').text());
						$('#encpnDiv').text($('input[name="encpn"]').val());

						$('#offcsImg').hide();
					}

				});
			}
		} else if ('EXTERNAL' == treeId) {
			
		} else if ('PERSONAL' == treeId) {
			$render.html($.templates("#ncrdUpdateTmpl").render(data));
		}
	},

	/**
	 * 내부 view 템플릿
	 * @param data
	 */
	setInternalViewTmpl : function(data) {
		var treeId = this.treeId;
		var nodeType = data.nodeType;
		if ('INTERNAL' == treeId) {
			if ('dept' == nodeType) {
				$render.html($.templates("#deptViewTmpl").render(data));
			} else if ('user' == nodeType || 'user_' == nodeType) {
				
				// 공통코드 가져오기
				$.post(ctx+'/sppartners/adb/selectOrgnztInfo.do', function(result) {
					data.authorList = result.authorList;
					
					// 입사일 포멧 수정
					var tmpEncpn = data.encpn;
					tmpEncpn = tmpEncpn.substring(0, 4) + '-' + tmpEncpn.substring(4, 6) + '-' + tmpEncpn.substring(6, 8);
					data.encpn = tmpEncpn;
					
					// 생일 포멧 수정
					var tmpBrthday = data.brthdy;
					tmpBrthday = tmpBrthday.substring(0, 4) + '-' + tmpBrthday.substring(4, 6) + '-' + tmpBrthday.substring(6, 8);
					data.brthdy = tmpBrthday;
					
					$render.html($.templates("#userViewTmpl").render(data));
					
					// 권한 체크박스.
					if ($('[name=authorArr]').val() != null) {
						var authorArr = $('[name=authorArr]').val().split(',');
						$.each(authorArr, function(i, author) {
							$.each($('[name=author]'), function(j, auth) {
								if ($(this).val() == author) {
									$(this).prop('checked', true);
								}
							});
						});
					}
				});
			}
		} else if ('EXTERNAL' == treeId) {
			
		} else if ('PERSONAL' == treeId) {
			$render.html($.templates("#ncrdViewTmpl").render(data));
		}
	}

}
