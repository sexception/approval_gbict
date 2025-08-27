package egovframework.com.pohangTp.community.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cmm.util.SubWidthReplace;
import egovframework.com.cop.bbs.service.Board;
import egovframework.com.cop.bbs.service.BoardMaster;
import egovframework.com.cop.bbs.service.BoardMasterVO;
import egovframework.com.cop.bbs.service.BoardVO;
import egovframework.com.cop.bbs.service.Comment;
import egovframework.com.cop.bbs.service.CommentVO;
import egovframework.com.cop.bbs.service.EgovBBSAttributeManageService;
import egovframework.com.cop.bbs.service.EgovBBSCommentService;
import egovframework.com.cop.bbs.service.EgovBBSManageService;
import egovframework.com.cop.bbs.service.MileageVO;
import egovframework.com.uat.uia.service.EgovLoginService;
import egovframework.com.uss.umt.service.UserManageVO;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
public class ComBbsController {

	@Resource(name = "EgovBBSAttributeManageService")
	private EgovBBSAttributeManageService bbsAttrbService;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	@Resource(name = "EgovBBSManageService")
	private EgovBBSManageService bbsMngService;

	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileService;

	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;
	
	@Autowired(required=false)
    protected EgovBBSCommentService bbsCommentService;

	/** EgovLoginService */
	@Resource(name = "loginService")
	private EgovLoginService loginService;

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "SubWidthReplace")
	SubWidthReplace subWidthReplace;

	@Autowired
	private DefaultBeanValidator beanValidator;


	/**
	 * @Method Name : BoardControll(actionType)
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 제어(List, View, Write)
	 * @return
	 */
	@RequestMapping(value = "/pohangTp/community/BoardControll{actTp}.do")
	public String BoardGsccControll(@PathVariable("actTp") String actTp, @ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		actTp = actTp.equals("") ? "List" : actTp;
		model.addAttribute("actTp", actTp);

		return "egovframework/pohangTP/community/bbs/comBbsTemplate";
	}

	/**
	 * @Method Name : comBbsList
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 List 화면
	 * @return
	 */
	@RequestMapping(value = "/pohangTp/community/comBbsList.do")
	public String comBbsList(@ModelAttribute("searchVO") BoardVO boardVO, ModelMap model) throws Exception {

		boardVO.setBbsId(boardVO.getBbsId());
		boardVO.setBbsNm(boardVO.getBbsNm());
		BoardMasterVO vo = new BoardMasterVO();

		vo.setBbsId(boardVO.getBbsId());

		BoardMasterVO master = bbsAttrbService.selectBBSMasterInf(vo);


		if(boardVO.getPageUnit() == 10) boardVO.setPageUnit(20);
		boardVO.setPageSize(propertyService.getInt("pageSize"));

		PaginationInfo paginationInfo = new PaginationInfo();

		paginationInfo.setCurrentPageNo(boardVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(boardVO.getPageUnit());
		paginationInfo.setPageSize(boardVO.getPageSize());

		boardVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		boardVO.setLastIndex(paginationInfo.getLastRecordIndex());
		boardVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		Map<String, Object> map = bbsMngService.selectBoardArticles(boardVO, master.getBbsAttrbCode());// 2011.09.07
		int totCnt = Integer.parseInt((String) map.get("resultCnt"));

		paginationInfo.setTotalRecordCount(totCnt);

		List<BoardVO> resultList = (List<BoardVO>) map.get("resultList");
		if(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119"))){
			for(int i=0; i< resultList.size(); i++){
			//resultList.get(i).setNttSj(subWidthReplace.subWidth(resultList.get(i).getNttSj(),290,"..."));
			}
		}else{
			for(int i=0; i< resultList.size(); i++){
			//	resultList.get(i).setNttSj(subWidthReplace.subWidth(resultList.get(i).getNttSj(),310,"..."));
			}
		}
		model.addAttribute("resultList", resultList);

		model.addAttribute("resultCnt", map.get("resultCnt"));
		model.addAttribute("boardVO", boardVO);
		model.addAttribute("brdMstrVO", master);
		model.addAttribute("paginationInfo", paginationInfo);

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuthenticated", isAuthenticated);

		return "egovframework/pohangTP/community/bbs/comBbsList";
	}

	/**
	 * @Method Name : comBbsWrite
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 Write 화면
	 * @return
	 */
	@RequestMapping(value = "/pohangTp/community/comBbsWrite.do")
	public String comBbsWrite(@ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();

		model.addAttribute("isAuthenticated", isAuthenticated);
		model.addAttribute("author", user.getAuthor());

		BoardMasterVO bdMstr = new BoardMasterVO();

		BoardMasterVO vo = new BoardMasterVO();
		if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119"))) {
			vo.setBbsId(boardVO.getBbsId());
			vo.setUniqId("0");
		} else {
			vo.setBbsId(boardVO.getBbsId());
			vo.setUniqId(user.getUniqId());
		}

		bdMstr = bbsAttrbService.selectBBSMasterInf(vo);
		model.addAttribute("bdMstr", bdMstr);

		// ----------------------------
		// 기본 BBS template 지정
		// ----------------------------
		if (bdMstr.getTmplatCours() == null || bdMstr.getTmplatCours().equals("")) {
			bdMstr.setTmplatCours("/css/egovframework/com/cop/tpl/egovBaseTemplate.css");
		}

		model.addAttribute("brdMstrVO", bdMstr);
		// //-----------------------------

		return "egovframework/pohangTP/community/bbs/comBbsWrite";
	}

	/**
	 * @Method Name : BoardControllInsert
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 글 등록(DB Insert)
	 * @return
	 */
	@RequestMapping("/pohangTp/community/BoardControllInsert.do")
	public String BoardControllInsert(final MultipartHttpServletRequest multiRequest, @ModelAttribute("searchVO") BoardVO boardVO, @ModelAttribute("bdMstr") BoardMaster bdMstr,
			@ModelAttribute("board") Board board, BindingResult bindingResult, SessionStatus status, ModelMap model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (!isAuthenticated && !(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119")))) {
			return "forward:/pohangTp/community/BoardControll.do";
		}

		beanValidator.validate(board, bindingResult);
		if (bindingResult.hasErrors()) {

			BoardMasterVO master = new BoardMasterVO();
			BoardMasterVO vo = new BoardMasterVO();

			vo.setBbsId(boardVO.getBbsId());
			vo.setUniqId(user.getUniqId());

			master = bbsAttrbService.selectBBSMasterInf(vo);

			model.addAttribute("bdMstr", master);

			// ----------------------------
			// 기본 BBS template 지정
			// ----------------------------
			if (master.getTmplatCours() == null || master.getTmplatCours().equals("")) {
				master.setTmplatCours("css/egovframework/com/cop/tpl/egovBaseTemplate.css");
			}

			model.addAttribute("brdMstrVO", master);
			// //-----------------------------

			return "egovframework/pohangTP/community/bbs/comBbsWrite";
		}

		List<FileVO> result = null;
		String atchFileId = "";

		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		if (!files.isEmpty()) {
			result = fileUtil.parseFileInf(files, "BBS_", 0, "", "", "portal");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		board.setAtchFileId(atchFileId);
		if (!(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119")))) {
			board.setFrstRegisterId(user.getUniqId());
		}
		board.setBbsId(board.getBbsId());

		// board.setNtcrNm(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
		// dummy로 지정됨)
		if (!(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119")))) {
			board.setPassword(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
									// dummy로
									// 지정됨)

			board.setNtcrId(user.getId()); // 게시물 통계 집계를 위해 등록자 ID 저장
			board.setNtcrNm(user.getName()); // 게시물 통계 집계를 위해 등록자 Name 저장
		}

		board.setNttCn(unscript(board.getNttCn())); // XSS 방지

		// bbsMngService.insertBoardArticle(board);
		if(board.getNotice().isEmpty()){
			board.setNotice("0");
		}
		bbsMngService.insertBoardArticle(board);
		
		//글 등록시 마일리지 저장
		MileageVO tempVO = new MileageVO();
		tempVO.setBbsCode("");
		//자유게시판
		if("BBSMSTR_000000000123".equals(board.getBbsId())){
			tempVO.setBbsCode("1");
		}
		//자료실
		if("BBSMSTR_000000000124".equals(board.getBbsId())){
			tempVO.setBbsCode("2");
		}
		//시스템사용문의
		if("BBSMSTR_000000000125".equals(board.getBbsId())){
			tempVO.setBbsCode("3");
		} 
		if(!tempVO.getBbsCode().equals("")){
			MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());	
			mileageVO.setEsntlId(user.getUniqId());
			int userMileage = bbsMngService.selectUserMileage(mileageVO);
			mileageVO.setMileage(userMileage+mileageVO.getMgBbsWrite().intValue());
			bbsMngService.updateUserMileage(mileageVO);
		}
		

		model.addAttribute("bbsId", boardVO.getBbsId());
		model.addAttribute("pageUnit", boardVO.getPageUnit());

		// status.setComplete();
		return "redirect:/pohangTp/community/BoardControll.do";
	}

	/**
	 * @Method Name : comBbsView
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 View 화면
	 * @return
	 */
	@RequestMapping(value = "/pohangTp/community/comBbsView.do")
	public String comBbsView(BoardVO boardVO, Model model) throws Exception {
		// 조회수 증가 여부 지정
		boardVO.setPlusCount(true);
		boardVO = bbsMngService.selectBoardArticle(boardVO);
		boardVO.setNttCn(boardVO.getNttCn().replaceAll("\r\n", "<br>"));
		model.addAttribute("boardVO", boardVO);

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		Boolean isCreater = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(boardVO.getFrstRegisterId().equalsIgnoreCase(user.getUniqId())){
			isCreater = true;
		}

		model.addAttribute("isAuthenticated", isAuthenticated);
		model.addAttribute("isCreater", isCreater);
		model.addAttribute("author", user.getAuthor());

		return "egovframework/pohangTP/community/bbs/comBbsView";
	}

	/**
	 * @Method Name : comBbsDelete
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 DB delete
	 * @return
	 */
	@RequestMapping("/pohangTp/community/comBbsDelete.do")
	public String comBbsDelete(@ModelAttribute("searchVO") BoardVO boardVO, @ModelAttribute("board") Board board, @ModelAttribute("bdMstr") BoardMaster bdMstr, ModelMap model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();

		if (isAuthenticated) {
			board.setLastUpdusrId(user.getUniqId());

			bbsMngService.deleteBoardArticle(board);
			//글 삭제 마일리지 삭제
			MileageVO tempVO = new MileageVO();
			tempVO.setBbsCode("");
			//자유게시판
			if("BBSMSTR_000000000123".equals(board.getBbsId())){
				tempVO.setBbsCode("1");
			}
			//자료실
			if("BBSMSTR_000000000124".equals(board.getBbsId())){
				tempVO.setBbsCode("2");
			}
			//시스템사용문의
			if("BBSMSTR_000000000125".equals(board.getBbsId())){
				tempVO.setBbsCode("3");
			} 
			if(!tempVO.getBbsCode().equals("")){
				MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());	
				mileageVO.setEsntlId(board.getFrstRegisterId());
				int userMileage = bbsMngService.selectUserMileage(mileageVO);
				if(userMileage-mileageVO.getMgBbsWrite().intValue()<=0){
					mileageVO.setMileage(0);
				}else{
					mileageVO.setMileage(userMileage-mileageVO.getMgBbsWrite().intValue());
				}
				
				bbsMngService.updateUserMileage(mileageVO);
				
				//글 삭제시 댓글에 대한 마일리지 삭제
				CommentVO commentVO = new CommentVO();
				commentVO.setBbsId(board.getBbsId());
				commentVO.setNttId(board.getNttId());
				commentVO.setSubRecordCountPerPage(1000);
				commentVO.setSubFirstIndex(0);
				Map<String, Object> map = bbsCommentService.selectCommentList_G(commentVO);
				List<Comment> comment = (List<Comment>) map.get("resultList");
				for(int i=0; i<comment.size(); i++){
					mileageVO.setEsntlId(comment.get(i).getWrterId());
					int userMileage2 = bbsMngService.selectUserMileage(mileageVO);
					if(userMileage2-mileageVO.getMgComment().intValue()<=0){
						mileageVO.setMileage(0);
					}else{
						mileageVO.setMileage(userMileage2-mileageVO.getMgComment().intValue());
					}
					bbsMngService.updateUserMileage(mileageVO);
				}
				
			}
		
		}
		

		model.addAttribute("bbsId", boardVO.getBbsId());
		model.addAttribute("pageUnit", boardVO.getPageUnit());
		model.addAttribute("pageIndex", boardVO.getPageIndex());
		model.addAttribute("searchCnd", boardVO.getSearchCnd());
		model.addAttribute("searchWrd", boardVO.getSearchWrd());
		return "redirect:/pohangTp/community/BoardControll.do";
	}

	/**
	 * 게시물 수정을 위한 수정페이지로 이동한다.
	 *
	 * @param boardVO
	 * @param vo
	 * @param sessionVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping("/pohangTp/community/comBbsModify.do")
	public String comBbsModify(@ModelAttribute("searchVO") BoardVO boardVO, @ModelAttribute("board") BoardVO vo, ModelMap model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("author", user.getAuthor());
		boardVO.setFrstRegisterId(user.getUniqId());

		BoardMaster master = new BoardMaster();
		BoardMasterVO bmvo = new BoardMasterVO();
		BoardVO bdvo = new BoardVO();

		vo.setBbsId(boardVO.getBbsId());

		master.setBbsId(boardVO.getBbsId());
		master.setUniqId(user.getUniqId());

		if (isAuthenticated) {
			bmvo = bbsAttrbService.selectBBSMasterInf(master);
			bdvo = bbsMngService.selectBoardArticle(boardVO);
		}

		model.addAttribute("result", bdvo);
		model.addAttribute("bdMstr", bmvo);

		// ----------------------------
		// 기본 BBS template 지정
		// ----------------------------
		if (bmvo.getTmplatCours() == null || bmvo.getTmplatCours().equals("")) {
			bmvo.setTmplatCours("/css/egovframework/com/cop/tpl/egovBaseTemplate.css");
		}

		model.addAttribute("brdMstrVO", bmvo);
		// //-----------------------------

		return "egovframework/pohangTP/community/bbs/comBbsModify";
	}

	/**
	 * 게시물에 대한 내용을 수정한다.
	 *
	 * @param boardVO
	 * @param board
	 * @param sessionVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping("/pohangTp/community/comBbsUpdate.do")
	public String comBbsUpdate(final MultipartHttpServletRequest multiRequest, @ModelAttribute("searchVO") BoardVO boardVO, @ModelAttribute("bdMstr") BoardMaster bdMstr,
			@ModelAttribute("board") Board board, BindingResult bindingResult, ModelMap model, SessionStatus status) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();

		String atchFileId = boardVO.getAtchFileId();

		beanValidator.validate(board, bindingResult);
		if (bindingResult.hasErrors()) {

			boardVO.setFrstRegisterId(user.getUniqId());

			BoardMaster master = new BoardMaster();
			BoardMasterVO bmvo = new BoardMasterVO();
			BoardVO bdvo = new BoardVO();

			master.setBbsId(boardVO.getBbsId());
			master.setUniqId(user.getUniqId());

			bmvo = bbsAttrbService.selectBBSMasterInf(master);
			bdvo = bbsMngService.selectBoardArticle(boardVO);

			model.addAttribute("result", bdvo);
			model.addAttribute("bdMstr", bmvo);

			return "egovframework/pohangTP/community/bbs/comBbsModify";
		}

		/*
		 * boardVO.setFrstRegisterId(user.getUniqId()); BoardMaster _bdMstr =
		 * new BoardMaster(); BoardMasterVO bmvo = new BoardMasterVO(); BoardVO
		 * bdvo = new BoardVO(); vo.setBbsId(boardVO.getBbsId());
		 * _bdMstr.setBbsId(boardVO.getBbsId());
		 * _bdMstr.setUniqId(user.getUniqId());
		 *
		 * if (isAuthenticated) { bmvo =
		 * bbsAttrbService.selectBBSMasterInf(_bdMstr); bdvo =
		 * bbsMngService.selectBoardArticle(boardVO); } //
		 */

		if (isAuthenticated) {
			final Map<String, MultipartFile> files = multiRequest.getFileMap();
			if (!files.isEmpty()) {
				if ("".equals(atchFileId)) {
					List<FileVO> result = fileUtil.parseFileInf(files, "BBS_", 0, atchFileId, "", "portal");
					atchFileId = fileMngService.insertFileInfs(result);
					board.setAtchFileId(atchFileId);
				} else {
					FileVO fvo = new FileVO();
					fvo.setAtchFileId(atchFileId);
					int cnt = fileMngService.getMaxFileSN(fvo);
					List<FileVO> _result = fileUtil.parseFileInf(files, "BBS_", cnt, atchFileId, "", "portal");
					fileMngService.updateFileInfs(_result);
				}
			}

			board.setLastUpdusrId(user.getUniqId());

//			board.setNtcrNm(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
//									// dummy로 지정됨)
//			board.setPassword(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
//									// dummy로 지정됨)

			board.setNttCn(unscript(board.getNttCn())); // XSS 방지

			if(board.getNotice().isEmpty()){
				board.setNotice("0");
			}

			bbsMngService.updateBoardArticle(board);
		}

		model.addAttribute("bbsId", boardVO.getBbsId());
		model.addAttribute("nttId", boardVO.getNttId());
		model.addAttribute("pageUnit", boardVO.getPageUnit());
		model.addAttribute("pageIndex", boardVO.getPageIndex());
		model.addAttribute("searchCnd", boardVO.getSearchCnd());
		model.addAttribute("searchWrd", boardVO.getSearchWrd());
		return "redirect:/pohangTp/community/BoardControllView.do";
		//return "forward:/pohangTp/community/BoardControll.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
	}
	
		@RequestMapping("/pohangTp/community/comMoveBbs.do")
		public String comMoveBbs(@ModelAttribute("searchVO") BoardVO boardVO,@RequestParam("moveBbsId") String moveBbsId  ,ModelMap model) throws Exception {

			LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
			Boolean isAuthenticated = false;
			if (user != null)
				isAuthenticated = user.isHomepageAdmin();
			model.addAttribute("author", user.getAuthor());
			boardVO.setFrstRegisterId(user.getUniqId());

			boardVO.setBbsId(moveBbsId);
			bbsMngService.moveBbsContent(boardVO);
			

			
			return "redirect:/pohangTp/community/BoardControll.do?bbsId="+moveBbsId;
		}
		
		@RequestMapping("/pohangTp/community/Mileage.do")
		public String mileage(@ModelAttribute("searchVO") BoardVO boardVO ,Model model) throws Exception {

			LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
			Boolean isAuthenticated = false;
			if (user != null)
				isAuthenticated = user.isHomepageAdmin();
			model.addAttribute("resultList", bbsMngService.selectMileageList());

			
			return "egovframework/pohangTP/community/mileage/mileage";
		}
		
		@RequestMapping("/pohangTp/community/MileageSave.do")
		public String mileageSave(@ModelAttribute("searchVO") MileageVO mileageVO ,@RequestParam("emptyGbn") String emptyGbn,Model model) throws Exception {

			LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
			Boolean isAuthenticated = false;
			if (user != null)
				isAuthenticated = user.isHomepageAdmin();
			
			if("0".equals(emptyGbn)){
				bbsMngService.insertMileage(mileageVO);
			}else{
				bbsMngService.updateMileage(mileageVO);
			}
			
			return "redirect:/pohangTp/community/Mileage.do";
		}
		
		@RequestMapping("/pohangTp/community/userMileageList.do")
		public String userMileageList(@ModelAttribute("searchVO") UserManageVO userManageVO ,Model model) throws Exception {

			LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
			Boolean isAuthenticated = false;
			if (user != null)
				isAuthenticated = user.isHomepageAdmin();
			if(userManageVO.getPageUnit() == 10) userManageVO.setPageUnit(20);
			userManageVO.setPageSize(propertyService.getInt("pageSize"));

			PaginationInfo paginationInfo = new PaginationInfo();

			paginationInfo.setCurrentPageNo(userManageVO.getPageIndex());
			paginationInfo.setRecordCountPerPage(userManageVO.getPageUnit());
			paginationInfo.setPageSize(userManageVO.getPageSize());

			userManageVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
			userManageVO.setLastIndex(paginationInfo.getLastRecordIndex());
			userManageVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

			model.addAttribute("resultList", bbsMngService.selectUserMileageList(userManageVO));
			model.addAttribute("orgnzt", bbsMngService.selectOrgnztGroup());
			
			int totCnt =bbsMngService.selectUserMileageListCnt(userManageVO);

			paginationInfo.setTotalRecordCount(totCnt);
			model.addAttribute("paginationInfo", paginationInfo);
			
			return "egovframework/pohangTP/community/mileage/userMileageList";
		}

		
		@RequestMapping("/pohangTp/community/comCopyBbs.do")
		public String comCopyBbs(final MultipartHttpServletRequest multiRequest, @ModelAttribute("searchVO") BoardVO boardVO, @ModelAttribute("bdMstr") BoardMaster bdMstr,
				@ModelAttribute("board") Board board, BindingResult bindingResult, ModelMap model, SessionStatus status) throws Exception {

			LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
			Boolean isAuthenticated = false;
			if (user != null)
				isAuthenticated = user.isHomepageAdmin();
			model.addAttribute("author", user.getAuthor());
			boardVO.setFrstRegisterId(user.getUniqId());

			boardVO.setBbsId(board.getBbsId());
			if (!(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119")))) {
				board.setFrstRegisterId(user.getUniqId());
			}

			// board.setNtcrNm(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
			// dummy로 지정됨)
			if (!(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119")))) {
				board.setPassword(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
										// dummy로
										// 지정됨)

				board.setNtcrId(user.getId()); // 게시물 통계 집계를 위해 등록자 ID 저장
				board.setNtcrNm(user.getName()); // 게시물 통계 집계를 위해 등록자 Name 저장
			}

			board.setNttCn(unscript(board.getNttCn())); // XSS 방지

			// bbsMngService.insertBoardArticle(board);
			if(board.getNotice().isEmpty()){
				board.setNotice("0");
			}
			bbsMngService.copyBbsContent(board);
			
			return "redirect:/pohangTp/community/BoardControll.do?bbsId="+board.getBbsIdNew();
		}

	/**
	 * XSS 방지 처리.
	 *
	 * @param data
	 * @return
	 */
	protected String unscript(String data) {
		if (data == null || data.trim().equals("")) {
			return "";
		}

		String ret = data;

		ret = ret.replaceAll("<(S|s)(C|c)(R|r)(I|i)(P|p)(T|t)", "&lt;script");
		ret = ret.replaceAll("</(S|s)(C|c)(R|r)(I|i)(P|p)(T|t)", "&lt;/script");

		ret = ret.replaceAll("<(O|o)(B|b)(J|j)(E|e)(C|c)(T|t)", "&lt;object");
		ret = ret.replaceAll("</(O|o)(B|b)(J|j)(E|e)(C|c)(T|t)", "&lt;/object");

		ret = ret.replaceAll("<(A|a)(P|p)(P|p)(L|l)(E|e)(T|t)", "&lt;applet");
		ret = ret.replaceAll("</(A|a)(P|p)(P|p)(L|l)(E|e)(T|t)", "&lt;/applet");

		ret = ret.replaceAll("<(E|e)(M|m)(B|b)(E|e)(D|d)", "&lt;embed");
		ret = ret.replaceAll("</(E|e)(M|m)(B|b)(E|e)(D|d)", "&lt;embed");

		ret = ret.replaceAll("<(F|f)(O|o)(R|r)(M|m)", "&lt;form");
		ret = ret.replaceAll("</(F|f)(O|o)(R|r)(M|m)", "&lt;form");

		return ret;
	}

}
