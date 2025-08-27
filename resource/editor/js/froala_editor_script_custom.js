/*
*=====================================
*=========	에디터 관련 javascript 추가 =========
*=====================================
*/
//v2.9.1까지 사용가능(적용버전 v2.9.1)
//아이디 hubizict@hubizict.com
//비번설정 54183377
;(function($) {
	var key = "3C11A5C7C4gC3E3A2D3B7A4B3F4C2C2zHMDUGENKACTMXQL==";
	var defaults = {
		key: key,
		language: 'ko',
		height: 400,
		toolbarButtonsSM: ['fullscreen', 'bold', 'italic', 'underline', 'fontFamily', 'fontSize', 'insertLink', 'insertImage', 'insertTable', 'undo', 'redo'],	// 화면줄어들때 버튼
		toolbarButtonsXS: ['fullscreen', 'bold', 'italic', 'underline', 'fontFamily', 'fontSize', 'insertLink', 'insertImage', 'insertTable', 'undo', 'redo'],	// 화면줄어들때 버튼
		imageInsertButtons: ['imageBack', '|', 'imageUpload', 'imageByURL'],
		imageUploadURL: '/editor/uploadImage.do',
		imageMaxSize: 1024 * 1024 * 10,
		imageAllowedTypes: ['jpeg', 'jpg', 'png', 'tif', 'tiff'],
		fileUploadURL: '/editor/uploadFile.do',
		fileMaxSize: 1024 * 1024 * 10000,
		fileAllowedTypes: ['*'],	// 미디어 타입으로만 지정 ['application/pdf', 'application/msword']
		videoUploadURL: '/editor/uploadVideo.do',
		videoMaxSize: 1024 * 1024 * 10,
		videoAllowedTypes : ['mp4'],
		fileListDivId: 'egovComFileList',
		hiddenFileName: 'atch_file_editor_id',
		inputFileId: '',
		sysUrl: window.location.protocol + "//" + window.location.host,
		txtAreaId: 'nttCn',
		toolbarSticky: false //툴바 고정 해제
	};

	$.fn.initEditor = function(options) {
		var editor = {};
		editor.options = $.extend({}, defaults, options);

		// 신규 파일선택 이벤트
		$('#'+editor.options.inputFileId).on('change', function() {
			fncFileUp(editor.options);
		});
		$(this).on('froalaEditor.initialized', function (e, ed) {
			// 기존파일 데이터 생성(수정 시)
			var hiddenId = $('input[name="' + options.hiddenFileName + '"]').val();
			if (hiddenId != null && hiddenId != '') {
				$.ajax({
					method : "POST",
					url : "/editor/fileList.do",
					data : {
						fileId : hiddenId
					}
				}).done(function(data) {
					// 파일 데이터 생성
					for (var i = 0; i < data.length; i++) {
						var html = data[i];
						var dom = defaultsDom(html);
						$('#' + options.fileListDivId).append(dom);
						// 업로드시 div 표시
						$('#' + options.fileListDivId).removeAttr('style');

						// 이벤트 추가(파일삭제)
						fncFileTrigger(html);
					}
				}).fail(function(err) {
				// console.log ('file delete problem: ' + JSON.stringify(err));
				})
			}
		})
		// uploaded -> inserted -> loaded
		.on('froalaEditor.image.uploaded', function (e, editor, response) {
			// Do something here.
			//console.log("uploaded");
		})
		.on('froalaEditor.image.loaded', function (e, editor, $img) {
			// Do something here.
//			console.log("loaded");
		})
		.on('froalaEditor.image.inserted', function (e, editor, $img, response) {
			// Do something here.
			//console.log("inserted");
		})
		// Catch image removal from the editor.
		.on('froalaEditor.image.removed', function (e, editor, $img) {
//			console.log($img);
			$.ajax({
				// Request method.
				method: "POST",
				// Request URL.
				url: "/editor/deleteImage.do",
				// Request params.
				data: {
					src: $img.attr('src')
				}
			})
			.done (function (data) {
				//console.log ('image was deleted');
			})
			.fail (function (err) {
				//console.log ('image delete problem: ' + JSON.stringify(err));
			})
		})
		// Catch image removal from the editor.
		.on('froalaEditor.file.unlink', function (e, ed, link) {
//			console.log(e, editor, link);
			//20210108 - 본문에 넣기 후 글 삭제 시 파일 삭제 방지로 인한 주석
//			fncUnlink(editor.options, link.getAttribute('href'));
		})
		.on('froalaEditor.file.uploaded', function (e, ed, html) {
			  // Do something here.
			if( editor.options.inputFileId != '' ) {
				var link = JSON.parse(html);

				var dom = defaultsDom(link);
				$('#'+options.fileListDivId).append(dom);
				// 업로드시 div 표시
				$('#' + options.fileListDivId).removeAttr('style');

				// 이벤트 추가
				fncFileTrigger(link);

				var atch_id = $('input[name="'+editor.options.hiddenFileName+'"]').val();

				if (atch_id.length == 0) {
					atch_id = link.fileId;
				} else {
					atch_id = atch_id + "," + link.fileId;
				}

				$('input[name="'+editor.options.hiddenFileName+'"]').val(atch_id);
			}

		})
		.on('froalaEditor.file.error', function(e, ed, error) {
			// 파일 업로드 시 에러 메시지
			var $popup = $(this).froalaEditor('popups.get', 'file.insert');
			var $layer = $popup.find('.fr-file-progress-bar-layer');
			var msg = '문제가 발생했습니다. 다시 시도하십시오.';

			if( error.code == 5 ) {	//File is too large.
				var maxSize = editor.options.fileMaxSize;
				msg = '파일 사이즈는 ' + fileSizeConvert(maxSize) + '이내로 등록 가능합니다.';
			}
			if( error.code == 6 ) {	//File file type is invalid.
				msg = '허용되지 않은 확장자입니다.';
			}
			$layer.find('h3').text(msg);
		})
		.on('froalaEditor.image.error', function(e, ed, error) {
			// 이미지 업로드 시 에러 메시지
			var $popup = $(this).froalaEditor('popups.get', 'image.insert');
			var $layer = $popup.find('.fr-image-progress-bar-layer');
			var msg = '문제가 발생했습니다. 다시 시도하십시오.';

			if( error.code == 5 ) {	//File is too large.
				var maxSize = editor.options.imageMaxSize;
				msg = '파일 사이즈는 ' + fileSizeConvert(maxSize) + '이내로 등록 가능합니다.';
			}
			if( error.code == 6 ) {	//Image file type is invalid.
				msg = '허용되지 않은 확장자입니다.';
			}
			$layer.find('h3').text(msg);
		}).on('froalaEditor.video.error', function(e, ed, error) {
			// 동영상 업로드 시 에러 메시지
			var $popup = $(this).froalaEditor('popups.get', 'video.insert');
			var $layer = $popup.find('.fr-video-progress-bar-layer');
			var msg = '문제가 발생했습니다. 다시 시도하십시오.';

			if (error.code == 5) { // File is too large.
				var maxSize = editor.options.videoMaxSize;
				msg = '파일 사이즈는 ' + fileSizeConvert(maxSize) + '이내로 등록 가능합니다.';
			}
			if (error.code == 6) { // Image file type is invalid.
				msg = '허용되지 않은 확장자입니다.';
			}
			$layer.find('h3').text(msg);
		}).on('froalaEditor.contentChanged', function (a,b,c) {
//	      console.log ('content changed', a,b,c);
	    })
	    .froalaEditor(editor.options);

		// 특정 파일 확장자만 지정
		if( editor.options.fileAllowedTypes.indexOf('*') == -1  ) {
			var ext = editor.options.fileAllowedTypes.toString();
			$('#' + editor.options.inputFileId).attr('accept', ext);
		}

		//파일 업로드(에디터 함수 사용)
		var fncFileUp = function(options) {
			var data = new FormData();
			var file = $('#' + options.inputFileId)[0].files[0];
			// 확장자 및 용량체크
			if( !fncValidate(options, file) ) {
				return;
			};
			data.append("file", file);
		    $.ajax({
		        type : 'post',
		        url : '/editor/uploadFile.do',
		        data : data,
		        processData : false,
		        contentType : false,
		        success : function(html) {
		        	// FileUploadInterceptor에서 필러링 처리
		        	if( html.fileId == null ) {
						$('#' + options.inputFileId).val("");
						alert ('허용되지 않은 확장자입니다.');
						return;
					}
		        	var dom = defaultsDom(html);
		        	$('#'+options.fileListDivId).append(dom);
		        	// 업로드시 div 표시
					$('#' + options.fileListDivId).removeAttr('style');

					// 이벤트 추가(파일삭제, 본문추가)
		        	fncFileTrigger(html);

		        	var atch_id = $('input[name="'+options.hiddenFileName+'"]').val();

		    		if (atch_id.length == 0) {
		    			atch_id = html.fileId;
		    		} else {
		    			atch_id = atch_id + "," + html.fileId;
		    		}

		    		$('input[name="'+options.hiddenFileName+'"]').val(atch_id);

		        	$('#'+options.inputFileId).val("");
		        },
		        error : function(error) {
		            alert("파일 업로드에 실패하였습니다.");
		            console.log(error);
		            console.log(error.status);
		        },
				xhr : function() { // 프로그래스
					var xhr = new window.XMLHttpRequest();
					console.log(options.fileListDivId);
					// 업로드 중 프로그래스바 표시
					var $fileDiv = $('#' + options.fileListDivId).closest('div');
					var $progress = $fileDiv.find('strong');

					$progress.css('background-color', 'palegreen');
					$progress.css('width', '6%');

					xhr.upload.addEventListener("progress", function(evt) {
						if (evt.lengthComputable) {
							var percentComplete = evt.loaded / evt.total;
							percentComplete = parseInt(percentComplete * 100);

							// 프로그래스바 이동
							if(percentComplete > 6) {
								$progress.css('width', percentComplete + '%');
							}

							if (percentComplete === 100) {
								$progress.removeAttr('style');
							}
						}
					}, false);

					return xhr;
				},
		    });
		}

		//파일삭제(에디터 함수 사용)
		var fncFileDel = function(options, link, name) {
			var text = $('#'+options.txtAreaId).froalaEditor('html.get', true);
			var replace_link = "<a class=\"fr-file\" href=\"" + link + "\" target=\"_blank\">" + name + "</a>";
			var new_text = text.replace(replace_link, '');
			$('#'+options.txtAreaId).froalaEditor('html.set', new_text);

			if( $('#'+options.txtAreaId).val() == "" || text == new_text ) { // 본문 삽입이 아닐때 첨부파일 목록 삭제
				fncUnlink(options, link);
			} else {	// 본문 삽입 시 에디터 자체 unlink함수 호출
				$('#'+options.txtAreaId).froalaEditor('undo.saveStep');
			}
		}

		//파일 에디터에 넣기
		var fncFileInsert = function(options, link, name) {
			$('#'+options.txtAreaId).froalaEditor('file.insert', link, name, {link: link});
		}

		//파일 이벤트 추가(삭제, 본문에 넣기)
		var fncFileTrigger = function(html) {
			$('#'+html.fileId).find('button:eq(0)').on('click', function() {
        		fncFileDel(options, html.link, html.originFileNm);
        	});
        	$('#'+html.fileId).find('button:eq(1)').on('click', function() {
        		fncFileInsert(options, html.link, html.originFileNm);
        	});
		}

		// 링크 삭제(파일 삭제)
		var fncUnlink = function(options, link) {
			$.ajax({
				// Request method.
				method: "POST",
				// Request URL.
				url: "/editor/deleteFile.do",
				// Request params.
				data: {
					src: link
				}
			})
			.done (function (data) {
				//console.log ('file was deleted');
				//링크 삭제시 파일 목록 삭제
				if( options.inputFileId != '' ) {
					var atch_id = $('input[name="'+options.hiddenFileName+'"]').val();

					var new_atch_id = "";
					for(i = 0; i <= atch_id.split(',').length-1; i++) {
						if (atch_id.split(',')[i] != data.fileId) {
							if (atch_id.split(',').length != 1) {
								if (new_atch_id == "") {
									new_atch_id = atch_id.split(',')[i];
								}
								else {
									new_atch_id = new_atch_id + "," + atch_id.split(',')[i];
								}
							}
						}
					}

					$('#' + data.fileId).remove();

					// 실제 넘기는 파일(hidden파일)
					$('input[name="' + options.hiddenFileName + '"]').val(new_atch_id);

					// 파일 없을 시 div 감춤
					if (new_atch_id == '') {
						$('#' + options.fileListDivId).attr('style', 'display:none;');
					}
				}
			})
			.fail (function (err) {
				//console.log ('file delete problem: ' + JSON.stringify(err));
			})
		}
	};
	// 파일 목록 생성
	var defaultsDom = function(html) {
		var fileIcon = fileExtIcon(html.fileExtsn);
		var fileSize = fileSizeConvert(html.fileSize);
		var dom = '<li class="' + fileIcon + '" id ="' + html.fileId + '">'
		+ "<strong>" + html.originFileNm + "</strong>"
		+ "<em>" + fileSize + "</em>"
		+ "<button type='button' class='btn_s bgcolor01'>삭제</button>"
		+ "<button type='button' class='btn_s bgcolor01'>본문에 넣기</button>"
		+ "</li>";
		return dom;
	}
	// 확장자 체크 및 용량 체크
	var fncValidate = function(options, file) {
		if( options.fileAllowedTypes.indexOf('*') == -1  ) {
			var ext = file.name.split('.').pop().toLowerCase();
			if( $.inArray(ext, options.fileAllowedTypes) == -1 ) {
				alert('허용되지 않은 확장자입니다.');
				$('#' + options.inputFileId).val("");
				return false;
			}
		}
		if( options.fileMaxSize > -1 ) {
			var fileSize = file.size;
			var maxSize = options.fileMaxSize;
			if( fileSize > maxSize ) {
				alert('파일 사이즈는 ' + fileSizeConvert(maxSize) + '이내로 등록 가능합니다.');
				$('#' + options.inputFileId).val("");
				return false;
			}
		}
		return true;
	}
	//파일 확장자별 아이콘
	function fileExtIcon(extsn) {
		var fileExtsn = extsn;
		var fileIcon = 'far fa-file';
		switch (fileExtsn) {
			case 'pdf':
				fileIcon = 'file_pdf';
				break;
			case 'ppt':
				fileIcon = 'file_ppt';
				break;
			case 'pptx':
				fileIcon = 'file_ppt';
				break;
			case 'xls':
				fileIcon = 'file_excel';
				break;
			case 'xlsx':
				fileIcon = 'file_excel';
				break;
			case 'doc':
				fileIcon = 'file_word';
				break;
			case 'docx':
				fileIcon = 'file_word';
				break;
			case 'hwp':
				fileIcon = 'file_word';
				break;
			case 'png':
				fileIcon = 'file_img';
				break;
			case 'jpg':
				fileIcon = 'file_img';
				break;
			case 'jpeg':
				fileIcon = 'file_img';
				break;
			case 'gif':
				fileIcon = 'file_img';
				break;
			case 'bmp':
				fileIcon = 'file_img';
				break;
			case 'zip':
				fileIcon = 'file_zip';
				break;
			case '7z':
				fileIcon = 'file_zip';
				break;
			case 'tif':
				fileIcon = 'file_img';
				break;
			case 'tiff':
				fileIcon = 'file_img';
				break;
			default:
				fileIcon = 'file_reg';
		}
		return fileIcon;
	}
	// 파일 사이즈 변경
	function fileSizeConvert(size) {
		var fileSize = size;
		if (fileSize / 1024 > 1024) {
			fileSize = (fileSize / (1024 * 1024)).toFixed(1) + "MB";
		} else {
			fileSize = (fileSize / 1024).toFixed(1) + "KB";
		}
		return fileSize;
	}
})(jQuery);
/*
*=====================================
*=========	에디터 관련 javascript 종료 =========
*=====================================
*/