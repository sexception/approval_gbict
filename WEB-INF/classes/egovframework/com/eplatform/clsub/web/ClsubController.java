package egovframework.com.eplatform.clsub.web;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.text.StringCharacterIterator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.vfs2.tasks.MkdirTask;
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
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.ComDefaultCodeVO;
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
import egovframework.com.cop.bbs.service.EgovBBSCommentService;
import egovframework.com.cop.bbs.service.EgovBBSManageService;
import egovframework.com.cop.smt.sim.service.EgovIndvdlSchdulManageService;
import egovframework.com.cop.smt.sim.service.IndvdlSchdulManageVO;
import egovframework.com.uat.uia.service.EgovLoginService;
import egovframework.com.utl.fcc.service.EgovFileUploadUtil;
import egovframework.com.utl.fcc.service.EgovFormBasedFileVo;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * @FileName : ClsubController.java
 * @Project : gbict
 * @Date : 2016. 6. 17.
 * @작성자 : 占쏙옙占싼쇽옙
 * @변경이력 :
 * @프로그램 설명 :
 */
@Controller
public class ClsubController {

	@Resource(name = "EgovBBSAttributeManageService")
	private EgovBBSAttributeManageService bbsAttrbService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	@Resource(name = "EgovFileMngService")
	private EgovFileMngService fileService;

	@Resource(name = "EgovFileMngService")
	private EgovFileMngService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

	@Resource(name = "EgovBBSManageService")
	private EgovBBSManageService bbsMngService;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	/** EgovLoginService */
	@Resource(name = "loginService")
	private EgovLoginService loginService;

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "SubWidthReplace")
	SubWidthReplace subWidthReplace;

	/** 일정관리 */
	@Resource(name = "egovIndvdlSchdulManageService")
	private EgovIndvdlSchdulManageService egovIndvdlSchdulManageService;
	
	/**
	 * @Method Name : clsubMainView
	 * @작성일 : 2016. 6. 7.
	 * @변경이력 :
	 * @Method 설명 : sw융합클러스터 메인페이지
	 * @return
	 * @throws Exception
	 */
	@IncludedInfo(name = "sw융합클러스터", listUrl = "/eplatform/clsub/MainView.do", order = 5, gid = 5)
	@RequestMapping(value = "/eplatform/clsub/MainView.do")
	public String clsubMainView(ModelMap model) throws Exception {

		// 공지사항
		BoardVO boardVO = new BoardVO();
		boardVO.setBbsId(egovMessageSource.getMessage("bbs051"));
		boardVO.setBbsNm("");
		boardVO.setFirstIndex(0);

		BoardMasterVO vo = new BoardMasterVO();

		vo.setBbsId(boardVO.getBbsId());
		BoardMasterVO master = bbsAttrbService.selectBBSMasterInf(vo);
		Map<String, Object> map = bbsMngService.selectBoardArticles(boardVO, master.getBbsAttrbCode());

		List<BoardVO> bb = (List<BoardVO>) map.get("resultList");

		for (int i = 0; i < bb.size(); i++) {
			bb.get(i).setNttSj(subWidthReplace.subWidth(bb.get(i).getNttSj(), 240, "..."));
		}

		model.addAttribute("resultList051", bb);

		model.addAttribute("boardVO", boardVO);
		model.addAttribute("brdMstrVO", master);

		return "egovframework/eplatform/clsub/MainView";

	}

	/**
	 * @Method Name : BoardControll(action 구분)
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 제어(List, View, Write)
	 * @return
	 */
	@RequestMapping(value = "/eplatform/clsub/BoardControll{actTp}.do")
	public String clsubBoardControllWriteView(@PathVariable("actTp") String actTp, @ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {

		actTp = actTp.equals("") ? "List" : actTp;
		model.addAttribute("actTp", actTp);

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuth", isAuthenticated);

		if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs041"))) {
			return "egovframework/eplatform/clsub/BizRes/PuResult";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs051"))) {
			return "egovframework/eplatform/clsub/Notification/Notice";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs061"))) {
			return "egovframework/eplatform/clsub/Notification/news";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs071"))) {
			return "egovframework/eplatform/clsub/Context/contextQnAList";
		} else if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs081"))) {
			return "egovframework/eplatform/clsub/Context/contextDataList";
		} else {
			return "egovframework/eplatform/clsub/BizRes/PuResultList";
		}
	}

	/**
	 * @Method Name : comBbsList
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 List 화면
	 * @return
	 */
	@RequestMapping(value = "/eplatform/clsub/comBbsList.do")
	public String clsubComBbsList(@ModelAttribute("searchVO") BoardVO boardVO, ModelMap model) throws Exception {

		boardVO.setBbsId(boardVO.getBbsId());
		boardVO.setBbsNm(boardVO.getBbsNm());
		BoardMasterVO vo = new BoardMasterVO();

		vo.setBbsId(boardVO.getBbsId());

		BoardMasterVO master = bbsAttrbService.selectBBSMasterInf(vo);

		boardVO.setPageUnit(propertyService.getInt("pageUnit"));
		boardVO.setPageSize(propertyService.getInt("pageSize"));

		PaginationInfo paginationInfo = new PaginationInfo();

		paginationInfo.setCurrentPageNo(boardVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(boardVO.getPageUnit());
		paginationInfo.setPageSize(boardVO.getPageSize());

		boardVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		boardVO.setLastIndex(paginationInfo.getLastRecordIndex());
		boardVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		Map<String, Object> map = bbsMngService.selectBoardArticles(boardVO, master.getBbsAttrbCode());
		int totCnt = Integer.parseInt((String) map.get("resultCnt"));

		List<BoardVO> resultList = (List<BoardVO>) map.get("resultList");

		for (int i = 0; i < resultList.size(); i++) {
			resultList.get(i).setNttSj(subWidthReplace.subWidth(resultList.get(i).getNttSj(), 290, "..."));
		}
		model.addAttribute("resultList", resultList);

		paginationInfo.setTotalRecordCount(totCnt);

		// model.addAttribute("resultList", map.get("resultList"));
		model.addAttribute("resultCnt", map.get("resultCnt"));
		model.addAttribute("boardVO", boardVO);
		model.addAttribute("brdMstrVO", master);
		model.addAttribute("paginationInfo", paginationInfo);

		return "egovframework/eplatform/clsub/bbs/comBbsList";
	}

	/**
	 * @Method Name : comBbsWrite
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 Write 화면
	 * @return
	 */
	@RequestMapping(value = "/eplatform/clsub/comBbsWrite.do")
	public String clsubComBbsWrite(@ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();

		if (!isAuthenticated && !(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs071")))) {
			return "forward:/eplatform/clsub/BoardControll.do";
		}
		model.addAttribute("isAuthenticated", isAuthenticated);

		BoardMasterVO bdMstr = new BoardMasterVO();

		BoardMasterVO vo = new BoardMasterVO();
		if (boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs071"))) {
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

		return "egovframework/eplatform/clsub/bbs/comBbsWrite";
	}

	/**
	 * @Method Name : BoardControllInsert
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 DB Insert
	 * @return
	 */
	@RequestMapping("/eplatform/clsub/BoardControllInsert.do")
	public String clsubBoardControllInsert(final MultipartHttpServletRequest multiRequest, @ModelAttribute("searchVO") BoardVO boardVO, @ModelAttribute("bdMstr") BoardMaster bdMstr,
			@ModelAttribute("board") Board board, BindingResult bindingResult, SessionStatus status, ModelMap model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (!isAuthenticated && !(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs071")))) {
			return "forward:/eplatform/clsub/BoardControll.do";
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

			return "redirect:/eplatform/clsub/BoardControll.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
		}

		List<FileVO> result = null;
		String atchFileId = "";

		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		if (!files.isEmpty()) {
			result = fileUtil.parseFileInf(files, "BBS_", 0, "", "", "");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		board.setAtchFileId(atchFileId);
		if (!(boardVO.getBbsId().equals(egovMessageSource.getMessage("bbs071")))) {
			board.setFrstRegisterId(user.getUniqId());
		}
		board.setBbsId(board.getBbsId());

		// board.setNtcrNm(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
		// dummy로 지정됨)
		if (!board.getBbsId().equals(egovMessageSource.getMessage("bbs071"))) {
			board.setPassword(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
									// dummy로 지정됨)

			board.setNtcrId(user.getId()); // 게시물 통계 집계를 위해 등록자 ID 저장
			board.setNtcrNm(user.getName()); // 게시물 통계 집계를 위해 등록자 Name 저장
		}

		board.setNttCn(unscript(board.getNttCn())); // XSS 방지

		// bbsMngService.insertBoardArticle(board);
		bbsMngService.insertBoardArticle(board);

		// status.setComplete();
		return "redirect:/eplatform/clsub/BoardControll.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
	}

	/**
	 * @Method Name : comBbsView
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 View 화면
	 * @return
	 */
	@RequestMapping(value = "/eplatform/clsub/comBbsView.do")
	public String clsubComBbsView(@ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {
		// 조회수 증가 여부 지정
		boardVO.setPlusCount(true);
		boardVO = bbsMngService.selectBoardArticle(boardVO);
		boardVO.setNttCn(boardVO.getNttCn().replaceAll("\r\n", "<br>"));
		model.addAttribute("boardVO", boardVO);

		return "egovframework/eplatform/clsub/bbs/comBbsView";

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
	@RequestMapping("/eplatform/clsub/comBbsModify.do")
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

		return "egovframework/eplatform/clsub/bbs/comBbsModify";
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
	@RequestMapping("/eplatform/clsub/comBbsUpdate.do")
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

			return "egovframework/eplatform/clsub/bbs/comBbsModify";
		}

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

			if (!board.getBbsId().equals(egovMessageSource.getMessage("bbs071"))) {
				board.setPassword(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를
										// 위해 dummy로 지정됨)
			}

			// board.setNtcrId(user.getId()); // 게시물 통계 집계를 위해 등록자 ID 저장
			// board.setNtcrNm(user.getName()); // 게시물 통계 집계를 위해 등록자 Name 저장

			board.setNttCn(unscript(board.getNttCn())); // XSS 방지

			bbsMngService.updateBoardArticle(board);
		}

		return "forward:/eplatform/clsub/BoardControll.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
	}

	/**
	 * @Method Name : comBbsDelete
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 DB delete
	 * @return
	 */
	@RequestMapping("/eplatform/clsub/comBbsDelete.do")
	public String puResultDelete(@ModelAttribute("searchVO") BoardVO boardVO, @ModelAttribute("board") Board board, @ModelAttribute("bdMstr") BoardMaster bdMstr, ModelMap model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();

		if (isAuthenticated) {
			board.setLastUpdusrId(user.getUniqId());

			bbsMngService.deleteBoardArticle(board);
		}

		return "redirect:/eplatform/clsub/BoardControll.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
	}

	/**
	 * @Method Name : comBbsView
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 공통 게시판 View 화면
	 * @return
	 */
	@RequestMapping(value = "/eplatform/clsub/Context/GoChkPwdQnA{actTp}.do")
	public String GoChkPwdQnA(@PathVariable("actTp") String actTp, @ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();

		// 조회수 증가 여부 지정
		// boardVO.setPlusCount(true);
		boardVO = bbsMngService.selectBoardArticle(boardVO);
		model.addAttribute("boardVO", boardVO);
		actTp = actTp.equals("") ? "view" : actTp;
		model.addAttribute("actTp", actTp);

		// 로그인 된 사용자는 암호 입력 없이 뷰 페이지로 이동
		if (isAuthenticated) {
			return "redirect:/eplatform/clsub/BoardControllView.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03&nttId=" + boardVO.getNttId();
		}
		return "egovframework/eplatform/clsub/Context/contextQnAChkPwd";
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
	@RequestMapping(value = "/eplatform/clsub/Context/chkPwdQnA{actTp}.do")
	public ModelAndView chkPwdQnA(@PathVariable("actTp") String actTp, @ModelAttribute("searchVO") BoardVO boardVO, Model model) throws Exception {
		ModelAndView mv = null;
		String password = bbsMngService.getPasswordInf_A(boardVO);
		String url = "?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
		if (password != null) {
			if (boardVO.getPassword().equals(password)) {
				model.addAttribute("boardVO", boardVO);
				// actTp의 값에 따라 View 혹은 Modify 페이지로 이동
				if (actTp.equals("view")) {
					mv = new ModelAndView("redirect:/eplatform/clsub/BoardControllView.do" + url + "&nttId=" + boardVO.getNttId());
					return mv;
				} else {
					mv = new ModelAndView("redirect:/eplatform/clsub/BoardControllModify.do" + url + "&nttId=" + boardVO.getNttId());
					return mv;
				}
			}
		}
		model.addAttribute("boardVO", boardVO);
		model.addAttribute("msg", "비밀번호가 일치하지 않습니다.");
		model.addAttribute("url", "/eplatform/clsub/BoardControll.do" + url);
		mv = new ModelAndView("egovframework/eplatform/clsub/inc/redirect");
		return mv;
	}

	/**
	 * @Method Name : clsubLogin
	 * @작성일 : 2016. 6. 17.
	 * @변경이력 :
	 * @Method 설명 : 클러스터 로그인 페이지
	 * @param loginVO
	 * @param request
	 * @param response
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/eplatform/clsub/clsubLogin.do")
	public String clsubLogin(@ModelAttribute("loginVO") LoginVO loginVO, HttpServletRequest request, HttpServletResponse response, ModelMap model) throws Exception {
		if (EgovComponentChecker.hasComponent("mberManageService")) {
			model.addAttribute("useMemberManage", "true");
		}

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuthenticated", isAuthenticated);

		return "/egovframework/eplatform/clsub/ClsubLogin";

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
	@RequestMapping(value = "/eplatform/clsub/actionLogin.do")
	public String actionLogin(@ModelAttribute("loginVO") LoginVO loginVO, HttpServletRequest request, ModelMap model) throws Exception {

		// 1. 일반 로그인 처리
		LoginVO resultVO = loginService.actionLogin(loginVO);

		if (resultVO != null && resultVO.getId() != null && !resultVO.getId().equals("")) {

			// 2-1. 로그인 정보를 세션에 저장
			request.getSession().setAttribute("loginVO", resultVO);

			return "redirect:/eplatform/clsub/MainView.do";

		} else {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "/egovframework/eplatform/clsub/ClsubLogin";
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
	 * @Method Name : clsubPrivate
	 * @작성일 : 2016. 6. 17.
	 * @변경이력 :
	 * @Method 설명 : 개인정보 처리방침 페이지
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/eplatform/clsub/private.do")
	public String clsubPrivate(ModelMap model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuthenticated", isAuthenticated);
		return "/egovframework/eplatform/clsub/Private";
	}

	/**
	 * @Method Name : clsubEmailSecurity
	 * @작성일 : 2016. 6. 17.
	 * @변경이력 :
	 * @Method 설명 : 이메일 무단수집거부 페이지
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/eplatform/clsub/emailSecurity.do")
	public String clsubEmailSecurity(ModelMap model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuthenticated", isAuthenticated);
		return "/egovframework/eplatform/clsub/EmailSecurity";
	}

	/**
	 * @Method Name : clsubBizResult
	 * @작성일 : 2016. 6. 7.
	 * @변경이력 : 2016. 7 27. (년도별 사업성과로 구별)
	 * @Method 설명 : sw융합클러스터 사업성과 페이지
	 * @return
	 */
	@RequestMapping(value = "/eplatform/clsub/BizRes/bizResult{actTp}.do")
	public String clsubBizResult(@PathVariable("actTp") String year) {
		return "egovframework/eplatform/clsub/BizRes/BizResult" + year;
	}

	/**
	 * @Method Name : clsubNews
	 * @작성일 : 2016. 6. 7.
	 * @변경이력 :
	 * @Method 설명 : sw융합클러스터 보도자료 페이지
	 * @return
	 */
	@RequestMapping(value = "/eplatform/clsub/Notification/newsView.do")
	public String clsubNewsView() {
		return "egovframework/eplatform/clsub/Notification/newsView";
	}

	/**
	 * @Method Name : clsubContextFaQ
	 * @작성일 : 2016. 6. 17.
	 * @변경이력 :
	 * @Method 설명 : 클러스터 - 자주묻는 질문 게시판
	 * @return
	 */
	@RequestMapping(value = "/eplatform/clsub/context/contextFaQ.do")
	public String clsubContextFaQ() {
		return "egovframework/eplatform/clsub/Context/contextFaQ";
	}

	/**
	 * @Method Name : clsubBusiness
	 * @작성일 : 2016. 6. 7.
	 * @변경이력 :
	 * @Method 설명 : sw융합클러스터 사업소개 페이지
	 * @return
	 */
	@RequestMapping(value = "/eplatform/clsub/business.do")
	public String clsubBusiness() {
		return "egovframework/eplatform/clsub/Business";
	}

	/**
	 * @Method Name : clsubSchedule
	 * @작성일 : 2016. 6. 7.
	 * @변경이력 :
	 * @Method 설명 : sw융합클러스터 사업일정 페이지
	 * @return
	 */
	@RequestMapping(value = "/eplatform/clsub/Schedule.do")
	public String clsubSchedule() {
		return "egovframework/eplatform/clsub/Schedule/Schedule";
	}

	/**
	 * 일정(월별) 목록을 조회한다.
	 * 
	 * @param searchVO
	 * @param commandMap
	 * @param indvdlSchdulManageVO
	 * @param model
	 * @return "egovframework/com/cop/smt/sim/EgovIndvdlSchdulManageMonthList"
	 * @throws Exception
	 */
	@SuppressWarnings({ "rawtypes", "unused" })
	@RequestMapping(value = "/eplatform/clsub/schedule/ScheduleList.do")
	public String egovIndvdlSchdulManageMonthList(@RequestParam Map<String, Object> commandMap, IndvdlSchdulManageVO indvdlSchdulManageVO, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

		// 일정구분 검색 유지
		model.addAttribute("schdulSe1", commandMap.get("schdulSe") == null ? "" : (String) commandMap.get("schdulSe"));
		model.addAttribute("searchKeyword", commandMap.get("searchKeyword") == null ? "" : (String) commandMap.get("searchKeyword"));
		model.addAttribute("searchCondition", commandMap.get("searchCondition") == null ? "" : (String) commandMap.get("searchCondition"));

		java.util.Calendar cal = java.util.Calendar.getInstance();

		String sYear = (String) commandMap.get("year");
		String sMonth = (String) commandMap.get("month");

		int iYear = cal.get(java.util.Calendar.YEAR);
		int iMonth = cal.get(java.util.Calendar.MONTH);
		int iDate = cal.get(java.util.Calendar.DATE);

		// 검색 설정
		String sSearchDate = "";
		if (sYear == null || sMonth == null) {
			sSearchDate += Integer.toString(iYear);
			sSearchDate += Integer.toString(iMonth + 1).length() == 1 ? "0" + Integer.toString(iMonth + 1) : Integer.toString(iMonth + 1);
		} else {
			iYear = Integer.parseInt(sYear);
			iMonth = Integer.parseInt(sMonth);
			sSearchDate += sYear;
			sSearchDate += Integer.toString(iMonth + 1).length() == 1 ? "0" + Integer.toString(iMonth + 1) : Integer.toString(iMonth + 1);
		}

		commandMap.put("userUniqId", user.getUniqId());

		commandMap.put("searchMonth", sSearchDate);
		commandMap.put("searchMode", "MONTH");

		/*
		 * if( indvdlSchdulManageVO.getSchdulKindCode() != null ) { String[]
		 * schdulKindCodeList =
		 * indvdlSchdulManageVO.getSchdulKindCode().split(",");
		 * model.addAttribute("schdulKindCodeList", schdulKindCodeList);
		 * commandMap.put("schdulKindCode", schdulKindCodeList); } else{
		 * indvdlSchdulManageVO.setSchdulKindCode("2"); String[]
		 * schdulKindCodeList =
		 * indvdlSchdulManageVO.getSchdulKindCode().split(",");
		 * commandMap.put("schdulKindCode", schdulKindCodeList); }
		 */
		// 코드값 화면 처음 조회시 모든 일정
		if (indvdlSchdulManageVO.getSchdulKindCode() == null) {
			indvdlSchdulManageVO.setSchdulKindCode("1,2,3,4");
		}
		String[] schdulKindCodeList = indvdlSchdulManageVO.getSchdulKindCode().split(",");
		model.addAttribute("schdulKindCodeList", schdulKindCodeList);
		commandMap.put("schdulKindCode", schdulKindCodeList);

		List resultList = egovIndvdlSchdulManageService.selectIndvdlSchdulManageRetrieve(commandMap);
		model.addAttribute("resultList", resultList);

		return "egovframework/eplatform/clsub/Schedule/Schedule";
	//	return "egovframework/com/cop/smt/sim/EgovIndvdlSchdulManageMonthList";
	}

	@RequestMapping(value = "/eplatform/clsub/actionLogout.do")
	public String actionLogout(HttpServletRequest request, ModelMap model) throws Exception {

		request.getSession().setAttribute("loginVO", null);
		return "redirect:/eplatform/clsub/MainView.do";
		// return "egovframework/eplatform/clsub/MainView";
	}

}
