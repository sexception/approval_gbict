package egovframework.com.eplatform.gscc.web;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.util.Date;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.ServletRequest;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.EgovComponentChecker;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.annotation.IncludedInfo;
import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cmm.util.SubWidthReplace;
import egovframework.com.cop.bbs.service.Board;
import egovframework.com.cop.bbs.service.BoardMaster;
import egovframework.com.cop.bbs.service.BoardMasterVO;
import egovframework.com.cop.bbs.service.BoardVO;
import egovframework.com.cop.bbs.service.EgovBBSAttributeManageService;
import egovframework.com.cop.bbs.service.EgovBBSManageService;
import egovframework.com.uat.uia.service.EgovLoginService;
import egovframework.com.utl.fcc.service.EgovFileUploadUtil;
import egovframework.com.utl.fcc.service.EgovFormBasedFileVo;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
public class GsccController {

	@Resource(name = "EgovBBSAttributeManageService")
	private EgovBBSAttributeManageService bbsAttrbService;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	@Resource(name = "EgovBBSManageService")
	private EgovBBSManageService bbsMngService;

	@Resource(name = "EgovFileMngService")
	private EgovFileMngService fileService;

	@Resource(name = "EgovFileMngService")
	private EgovFileMngService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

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
	 * @Method Name : gsccMainView
	 * @작성일 : 2016. 6. 8.
	 * @변경이력 :
	 * @Method 설명 : gscc 메인페이지
	 * @return
	 * @throws Exception
	 */
	@IncludedInfo(name = " 경북 sw융합센터", listUrl = "/eplatform/gscc/gsccMainView.do", order = 6, gid = 6)
	@RequestMapping(value = "/eplatform/gscc/gsccMainView.do")
	public String gsccMainView(ModelMap model) throws Exception {

		// 사업공고
		BoardVO boardVO = new BoardVO();
		boardVO.setFirstIndex(0);
		boardVO.setBbsId(egovMessageSource.getMessage("bbs091"));
		boardVO.setBbsNm("사업공고");
		BoardMasterVO vo = new BoardMasterVO();

		vo.setBbsId(egovMessageSource.getMessage("bbs091"));
		BoardMasterVO master = bbsAttrbService.selectBBSMasterInf(vo);
		Map<String, Object> map = bbsMngService.selectBoardArticles(boardVO, master.getBbsAttrbCode());
		List<BoardVO> resultList091 = (List<BoardVO>) map.get("resultList");
		
		for(int i=0; i< resultList091.size(); i++){
			resultList091.get(i).setNttSj(subWidthReplace.subWidth(resultList091.get(i).getNttSj(),240,"..."));
		}
		model.addAttribute("resultList091", resultList091);

		// 새소식
		boardVO = new BoardVO();
		boardVO.setFirstIndex(0);
		boardVO.setBbsId(egovMessageSource.getMessage("bbs101"));
		boardVO.setBbsNm("새소식");
		vo = new BoardMasterVO();

		vo.setBbsId(egovMessageSource.getMessage("bbs101"));
		master = bbsAttrbService.selectBBSMasterInf(vo);
		map = bbsMngService.selectBoardArticles(boardVO, master.getBbsAttrbCode());
		List<BoardVO> resultList101 = (List<BoardVO>) map.get("resultList");
		
		for(int i=0; i< resultList101.size(); i++){
			resultList101.get(i).setNttSj(subWidthReplace.subWidth(resultList101.get(i).getNttSj(),240,"..."));
		}
		model.addAttribute("resultList101", resultList101);

		// 센터신문고
		boardVO = new BoardVO();
		boardVO.setFirstIndex(0);
		boardVO.setBbsId(egovMessageSource.getMessage("bbs119"));
		boardVO.setBbsNm("센터신문고");
		vo = new BoardMasterVO();

		vo.setBbsId(egovMessageSource.getMessage("bbs119"));
		master = bbsAttrbService.selectBBSMasterInf(vo);
		map = bbsMngService.selectBoardArticles(boardVO, master.getBbsAttrbCode());
		model.addAttribute("resultList119", map.get("resultList"));
		
		List<BoardVO> resultList119 = (List<BoardVO>) map.get("resultList");
		
		for(int i=0; i< resultList119.size(); i++){
			resultList119.get(i).setNttSj(subWidthReplace.subWidth(resultList119.get(i).getNttSj(),230,"..."));
		}
		model.addAttribute("resultList119", resultList119);

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuthenticated", isAuthenticated);

		return "egovframework/eplatform/gscc/gsccMainView";
	}

	/**
	 * @Method Name : BoardControll(actionType)
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 제어(List, View, Write)
	 * @return
	 */
	@RequestMapping(value = "/eplatform/gscc/BoardControll{actTp}.do")
	public String BoardGsccControll(@PathVariable("actTp") String actTp, @ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {

		actTp = actTp.equals("") ? "List" : actTp;
		model.addAttribute("actTp", actTp);

		if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs091"))) {
			return "egovframework/eplatform/gscc/bizInfo/bizNotice";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs101"))) {
			return "egovframework/eplatform/gscc/notice/gbictNews";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs111"))) {
			return "egovframework/eplatform/gscc/notice/crdnsPublic";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs112"))) {
			return "egovframework/eplatform/gscc/notice/bidNotice";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs113"))) {
			return "egovframework/eplatform/gscc/notice/empmNotice";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs114"))) {
			return "egovframework/eplatform/gscc/notice/mediaReport";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs115"))) {
			return "egovframework/eplatform/gscc/notice/reportNews";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs116"))) {
			return "egovframework/eplatform/gscc/notice/newsLetter";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs117"))) {
			return "egovframework/eplatform/gscc/context/contextData";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs118"))) {
			return "egovframework/eplatform/gscc/context/statistics";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119"))) {
			return "egovframework/eplatform/gscc/context/gbictBbs";
		} else {
			return "egovframework/eplatform/gscc/bizInfo/bizPublic";
		}
	}

	/**
	 * @Method Name : comBbsList
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 List 화면
	 * @return
	 */
	@RequestMapping(value = "/eplatform/gscc/comBbsList.do")
	public String comBbsList(@ModelAttribute("searchVO") BoardVO boardVO, ModelMap model) throws Exception {

		boardVO.setBbsId(boardVO.getBbsId());
		boardVO.setBbsNm(boardVO.getBbsNm());
		BoardMasterVO vo = new BoardMasterVO();

		vo.setBbsId(boardVO.getBbsId());

		BoardMasterVO master = bbsAttrbService.selectBBSMasterInf(vo);

		boardVO.setPageUnit(propertyService.getInt("pageUnit"));
		boardVO.setPageSize(propertyService.getInt("pageSize"));

		PaginationInfo paginationInfo = new PaginationInfo();

		if(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs115"))){
			paginationInfo.setCurrentPageNo(boardVO.getPageIndex());
			paginationInfo.setRecordCountPerPage(boardVO.getPageUnit());
			paginationInfo.setPageSize(boardVO.getPageSize());

			boardVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
			boardVO.setLastIndex(paginationInfo.getLastRecordIndex());
			boardVO.setRecordCountPerPage(9);
		}else{
			paginationInfo.setCurrentPageNo(boardVO.getPageIndex());
			paginationInfo.setRecordCountPerPage(boardVO.getPageUnit());
			paginationInfo.setPageSize(boardVO.getPageSize());

			boardVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
			boardVO.setLastIndex(paginationInfo.getLastRecordIndex());
			boardVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		}
		
		Map<String, Object> map = bbsMngService.selectBoardArticles(boardVO, master.getBbsAttrbCode());// 2011.09.07
		int totCnt = Integer.parseInt((String) map.get("resultCnt"));

		paginationInfo.setTotalRecordCount(totCnt);
		
		List<BoardVO> resultList = (List<BoardVO>) map.get("resultList");
		if(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119"))){
			
			for(int i=0; i< resultList.size(); i++){
				resultList.get(i).setNttSj(subWidthReplace.subWidth(resultList.get(i).getNttSj(),290,"..."));
			}
		}else{			
			for(int i=0; i< resultList.size(); i++){
				resultList.get(i).setNttSj(subWidthReplace.subWidth(resultList.get(i).getNttSj(),310,"..."));
			}
		}
		model.addAttribute("resultList", resultList);

	//	model.addAttribute("resultList", map.get("resultList"));
		model.addAttribute("resultCnt", map.get("resultCnt"));
		model.addAttribute("boardVO", boardVO);
		model.addAttribute("brdMstrVO", master);
		model.addAttribute("paginationInfo", paginationInfo);

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuthenticated", isAuthenticated);
		
		if(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs115"))){
			return "egovframework/eplatform/gscc/bbs/newsViewList";
		}else{
			return "egovframework/eplatform/gscc/bbs/comBbsList";
		}		
	}

	/**
	 * @Method Name : comBbsWrite
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 Write 화면
	 * @return
	 */
	@RequestMapping(value = "/eplatform/gscc/comBbsWrite.do")
	public String comBbsWrite(@ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();

		if (!isAuthenticated && !(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119")))) {
			return "forward:/eplatform/clsub/BoardControll.do";
		}
		model.addAttribute("isAuthenticated", isAuthenticated);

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

		if(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs115"))){
			return "egovframework/eplatform/gscc/bbs/newsViewWrite";
		}else{
			return "egovframework/eplatform/gscc/bbs/comBbsWrite";
		}		
		
	}

	/**
	 * @Method Name : BoardControllInsert
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 글 등록(DB Insert)
	 * @return
	 */
	@RequestMapping("/eplatform/gscc/BoardControllInsert.do")
	public String BoardControllInsert(final MultipartHttpServletRequest multiRequest, @ModelAttribute("searchVO") BoardVO boardVO, @ModelAttribute("bdMstr") BoardMaster bdMstr,
			@ModelAttribute("board") Board board, BindingResult bindingResult, SessionStatus status, ModelMap model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (!isAuthenticated && !(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs119")))) {
			return "forward:/eplatform/gscc/BoardControll.do";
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

			return "egovframework/eplatform/gscc/notice/gbictNewsWrite";
		}

		List<FileVO> result = null;
		String atchFileId = "";

		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		if (!files.isEmpty()) {
			result = fileUtil.parseFileInf(files, "BBS_", 0, "", "", "");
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
		bbsMngService.insertBoardArticle(board);

		// status.setComplete();
		return "redirect:/eplatform/gscc/BoardControll.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
	}

	/**
	 * @Method Name : comBbsView
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 View 화면
	 * @return
	 */
	@RequestMapping(value = "/eplatform/gscc/comBbsView.do")
	public String comBbsView(BoardVO boardVO, Model model) throws Exception {
		// 조회수 증가 여부 지정
		boardVO.setPlusCount(true);
		boardVO = bbsMngService.selectBoardArticle(boardVO);
		boardVO.setNttCn(boardVO.getNttCn().replaceAll("\r\n", "<br>"));
		model.addAttribute("boardVO", boardVO);

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuthenticated", isAuthenticated);

		if(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs115"))){
			return "egovframework/eplatform/gscc/bbs/newsView";
		}else{
			return "egovframework/eplatform/gscc/bbs/comBbsView";
		}		
	}

	/**
	 * @Method Name : comBbsDelete
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 DB delete
	 * @return
	 */
	@RequestMapping("/eplatform/gscc/comBbsDelete.do")
	public String comBbsDelete(@ModelAttribute("searchVO") BoardVO boardVO, @ModelAttribute("board") Board board, @ModelAttribute("bdMstr") BoardMaster bdMstr, ModelMap model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();

		if (isAuthenticated) {
			board.setLastUpdusrId(user.getUniqId());

			bbsMngService.deleteBoardArticle(board);
		}

		return "redirect:/eplatform/gscc/BoardControll.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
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
	@RequestMapping("/eplatform/gscc/comBbsModify.do")
	public String comBbsModify(@ModelAttribute("searchVO") BoardVO boardVO, @ModelAttribute("board") BoardVO vo, ModelMap model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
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
		
		if(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs115"))){
			return "egovframework/eplatform/gscc/bbs/newsViewModify";
		}else{
			return "egovframework/eplatform/gscc/bbs/comBbsModify";
		}	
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
	@RequestMapping("/eplatform/gscc/comBbsUpdate.do")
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

			return "egovframework/eplatform/gscc/bbs/comBbsModify";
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
					List<FileVO> result = fileUtil.parseFileInf(files, "BBS_", 0, atchFileId, "", "");
					atchFileId = fileMngService.insertFileInfs(result);
					board.setAtchFileId(atchFileId);
				} else {
					FileVO fvo = new FileVO();
					fvo.setAtchFileId(atchFileId);
					int cnt = fileMngService.getMaxFileSN(fvo);
					List<FileVO> _result = fileUtil.parseFileInf(files, "BBS_", cnt, atchFileId, "", "");
					fileMngService.updateFileInfs(_result);
				}
			}

			board.setLastUpdusrId(user.getUniqId());

//			board.setNtcrNm(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
//									// dummy로 지정됨)
//			board.setPassword(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
//									// dummy로 지정됨)

			board.setNttCn(unscript(board.getNttCn())); // XSS 방지

			bbsMngService.updateBoardArticle(board);
		}

		return "forward:/eplatform/gscc/BoardControll.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
	}

	/**
	 * @Method Name : GoGbictBbsChkPwd
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 융합센터 비밀글 선택시 비밀번호 입력 여부 확인
	 * @return
	 */
	@RequestMapping(value = "/eplatform/gscc/context/GoGbictBbsChkPwd{actTp}.do")
	public String GoGbictBbsChkPwd(@PathVariable("actTp") String actTp, @ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {

		// 조회수 증가 여부 지정
		// boardVO.setPlusCount(true);
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		boardVO = bbsMngService.selectBoardArticle(boardVO);
		model.addAttribute("boardVO", boardVO);
		actTp = actTp.equals("") ? "view" : actTp;
		model.addAttribute("actTp", actTp);
		if (isAuthenticated) {
			return "redirect:/eplatform/gscc/BoardControllView.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03&nttId=" + boardVO.getNttId();
		} else {
			return "egovframework/eplatform/gscc/context/gbictBbsChkPwd";
		}
	}

	/**
	 * @Method Name : chkPwdQnA
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 익명게시판 비밀번호 확인 휴 게시물 보기
	 * @param boardVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/eplatform/gscc/Context/gbictBbsChkPwd{actTp}.do")
	public ModelAndView gbictBbsChkPwd(@PathVariable("actTp") String actTp, @ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {
		ModelAndView mv = null;
		int password = bbsMngService.getPwdInf_B(boardVO);
		String url = "?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
		if (password == 0) {
			model.addAttribute("boardVO", boardVO);
			model.addAttribute("msg", "비밀번호가 일치하지 않습니다.");
			model.addAttribute("url", "/eplatform/gscc/BoardControll.do" + url);
			mv = new ModelAndView("egovframework/eplatform/gscc/inc/redirect");
			return mv;
		} else {
			if (actTp.equals("view")) {
				mv = new ModelAndView("redirect:/eplatform/gscc/BoardControllView.do" + url + "&nttId=" + boardVO.getNttId());
				return mv;
			} else {
				mv = new ModelAndView("redirect:/eplatform/gscc/BoardControllModify.do" + url + "&nttId=" + boardVO.getNttId());
				return mv;
			}

		}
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

	/**
	 * @Method Name : prtnResult
	 * @작성일 : 2016. 6. 17.
	 * @변경이력 :
	 * @Method 설명 : 융합센터 추진성과 페이지
	 * @return
	 */
	// @RequestMapping(value = "/eplatform/gscc/bizInfo/prtnResult.do")
	// public String prtnResult() {return
	// "egovframework/eplatform/gscc/bizInfo/prtnResult";}

	@RequestMapping(value = "/eplatform/gscc/actionLogout.do")
	public String actionLogout(HttpServletRequest request, ModelMap model) throws Exception {

		request.getSession().setAttribute("loginVO", null);

		return "redirect:/eplatform/gscc/gsccMainView.do";
	}

	/**
	 * 일반(세션) 로그인을 처리한다
	 * 
	 * @param vo
	 *            - 아이디, 비밀번호가 담긴 LoginVO
	 * @param request
	 *            - 세션처리를 위한 HttpServletRequest
	 * @return result - 로그인결과(세션정보)
	 * @exception Exception
	 */
	@RequestMapping(value = "/eplatform/gscc/actionLogin.do")
	public String actionLogin(@ModelAttribute("loginVO") LoginVO loginVO, HttpServletRequest request, ModelMap model) throws Exception {

		// 1. 일반 로그인 처리
		LoginVO resultVO = loginService.actionLogin(loginVO);

		if (resultVO != null && resultVO.getId() != null && !resultVO.getId().equals("")) {

			// 2-1. 로그인 정보를 세션에 저장
			request.getSession().setAttribute("loginVO", resultVO);

			return "redirect:/eplatform/gscc/gsccMainView.do";

		} else {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "/egovframework/eplatform/gscc/gsccLogin";
		}
	}

	/**
	 * @Method Name : gsccLogin
	 * @작성일 : 2016. 6. 17.
	 * @변경이력 :
	 * @Method 설명 : 융합센터 로그인 페이지
	 * @param loginVO
	 * @param request
	 * @param response
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/eplatform/gscc/gsccLogin.do")
	public String gsccLogin(@ModelAttribute("loginVO") LoginVO loginVO, HttpServletRequest request, HttpServletResponse response, ModelMap model) throws Exception {
		if (EgovComponentChecker.hasComponent("mberManageService")) {
			model.addAttribute("useMemberManage", "true");
		}
		
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuthenticated", isAuthenticated);
		
		return "/egovframework/eplatform/gscc/gsccLogin";

	}

	/**
	 * @Method Name : gsccPrivate
	 * @작성일 : 2016. 6. 17.
	 * @변경이력 :
	 * @Method 설명 : 개인정보 처리방침 페이지
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/eplatform/gscc/private.do")
	public String gsccPrivate(ModelMap model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuthenticated", isAuthenticated);
		return "/egovframework/eplatform/gscc/Private";
	}

	/**
	 * @Method Name : gsccEmailSecurity
	 * @작성일 : 2016. 6. 17.
	 * @변경이력 :
	 * @Method 설명 : 이메일 무단수집거부 페이지
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/eplatform/gscc/emailSecurity.do")
	public String gsccEmailSecurity(ModelMap model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuthenticated", isAuthenticated);
		return "/egovframework/eplatform/gscc/EmailSecurity";
	}
}
