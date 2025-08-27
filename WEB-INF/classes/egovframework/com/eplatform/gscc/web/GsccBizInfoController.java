package egovframework.com.eplatform.gscc.web;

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

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cmm.util.SubWidthReplace;
import egovframework.com.cop.bbs.service.Board;
import egovframework.com.cop.bbs.service.BoardMaster;
import egovframework.com.cop.bbs.service.BoardMasterVO;
import egovframework.com.cop.bbs.service.BoardVO;
import egovframework.com.cop.bbs.service.EgovBBSAttributeManageService;
import egovframework.com.cop.bbs.service.EgovBBSManageService;
import egovframework.com.eplatform.gscc.service.TbBusinessNoticeBoard;
import egovframework.com.eplatform.gscc.service.TbBusinessNoticeBoardVO;
import egovframework.com.eplatform.gscc.service.TbBusinessNoticeService;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
public class GsccBizInfoController {

	@Resource(name = "EgovBBSAttributeManageService")
    private EgovBBSAttributeManageService bbsAttrbService;
	
	@Resource(name = "propertiesService")
    protected EgovPropertyService propertyService;
	
	@Resource(name = "EgovBBSManageService")
    private EgovBBSManageService bbsMngService;
	
	@Resource(name = "TbBusinessNoticeService")
	private TbBusinessNoticeService tbBusinessNoticeService;
	
	@Resource(name = "EgovFileMngService")
    private EgovFileMngService fileService;
	
    @Resource(name = "EgovFileMngService")
    private EgovFileMngService fileMngService;

    @Resource(name = "EgovFileMngUtil")
    private EgovFileMngUtil fileUtil;
    
    @Resource(name = "SubWidthReplace")
	SubWidthReplace subWidthReplace;
	
	@Autowired
    private DefaultBeanValidator beanValidator;
	
	
	/**
	 * @Method Name : bizNoticeList
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 사업공고 게시판 List 화면
	 * @return
	 */
	@RequestMapping(value = "/eplatform/gscc/bizNoticeList.do")
	public String bizNoticeList(@ModelAttribute("searchVO") TbBusinessNoticeBoardVO boardVO, ModelMap model) throws Exception {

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

		List<TbBusinessNoticeBoardVO> resultList = tbBusinessNoticeService.selectBusinessNoticeList(boardVO);//2011.09.07
		int totCnt = tbBusinessNoticeService.selectBusinessNoticeListTotCnt(boardVO);
		
		for(int i=0; i< resultList.size(); i++){
			resultList.get(i).setNttSj(subWidthReplace.subWidth(resultList.get(i).getNttSj(),195,"..."));
		}

		paginationInfo.setTotalRecordCount(totCnt);
		
		model.addAttribute("resultList", resultList);

		//model.addAttribute("resultList", resultList);
		model.addAttribute("resultCnt", totCnt);
		model.addAttribute("boardVO", boardVO);
		model.addAttribute("brdMstrVO", master);
		model.addAttribute("paginationInfo", paginationInfo);
		
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		model.addAttribute("isAuthenticated", isAuthenticated);
		
		return "egovframework/eplatform/gscc/bbs/bizNoticeList";
	}
	
	/**
	 * @Method Name : bizNoticeWrite
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 사업공고 게시판 Write 화면
	 * @return
	 */
	@RequestMapping(value = "/eplatform/gscc/bizNoticeWrite.do")
	public String bizNoticeWrite(@ModelAttribute("searchVO") TbBusinessNoticeBoardVO boardVO, Model model) throws Exception {
		
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();

		if (!isAuthenticated) {
			return "forward:/eplatform/clsub/BoardControll.do";
		}
		
		BoardMasterVO bdMstr = new BoardMasterVO();

	    BoardMasterVO vo = new BoardMasterVO();
	    vo.setBbsId(boardVO.getBbsId());
	    vo.setUniqId(user.getUniqId());

	    bdMstr = bbsAttrbService.selectBBSMasterInf(vo);
	    model.addAttribute("bdMstr", bdMstr);

		//----------------------------
		// 기본 BBS template 지정 
		//----------------------------
		if (bdMstr.getTmplatCours() == null || bdMstr.getTmplatCours().equals("")) {
		    bdMstr.setTmplatCours("/css/egovframework/com/cop/tpl/egovBaseTemplate.css");
		}

		model.addAttribute("brdMstrVO", bdMstr);
		model.addAttribute("areaNo", user.getAreaNo());
		model.addAttribute("middleTelNo", user.getMiddleTelNo());
		model.addAttribute("endTelNo", user.getEndTelNo());
		model.addAttribute("orgnztId", user.getOrgnztId());
		model.addAttribute("orgnztNm", user.getOrgnztNm());
		////-----------------------------
		
		return "egovframework/eplatform/gscc/bbs/bizNoticeWrite";
	}
	

	/**
	  * @Method Name : prtnResult
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 7. 27.
	  * @변경이력 : 
	  * @Method 설명 : 사업안내 - 추진성과 페이지
	  * @param tab
	  * @return
	  * @throws Exception
	  */
	@RequestMapping(value = "/eplatform/gscc/bizInfo/prtnResult{tab}.do")
	public String prtnResult(@PathVariable("tab")String tab) throws Exception{

		return "egovframework/eplatform/gscc/bizInfo/prtnResult" + tab;
		
	}
	
	/**
	  * @Method Name : bizIntrcn
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 7. 27.
	  * @변경이력 : 
	  * @Method 설명 : 사업안내 - 사업소개 페이지
	  * @param tab
	  * @return
	  * @throws Exception
	  */
	@RequestMapping(value = "/eplatform/gscc/bizInfo/bizIntrcn{tab}.do")
	public String bizIntrcn(@PathVariable("tab")String tab) throws Exception{

		return "egovframework/eplatform/gscc/bizInfo/bizIntrcn" + tab;
	}
	
	/**
	 * @Method Name : bizNoticeInsert
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 사업공고 게시판 글 등록(DB Insert)
	 * @return
	 */
	@RequestMapping("/eplatform/gscc/bizNoticeInsert.do")
    public String bizNoticeInsert(final MultipartHttpServletRequest multiRequest, @ModelAttribute("searchVO") TbBusinessNoticeBoardVO boardVO,
    	    @ModelAttribute("bdMstr") BoardMaster bdMstr, @ModelAttribute("board") TbBusinessNoticeBoard board, BindingResult bindingResult, SessionStatus status,
    	    ModelMap model) throws Exception {
		
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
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

		    //----------------------------
		    // 기본 BBS template 지정 
		    //----------------------------
		    if (master.getTmplatCours() == null || master.getTmplatCours().equals("")) {
			master.setTmplatCours("css/egovframework/com/cop/tpl/egovBaseTemplate.css");
		    }

		    model.addAttribute("brdMstrVO", master);
		    ////-----------------------------

		    return "egovframework/eplatform/gscc/notice/bizNoticeWrite";
		}

		List<FileVO> result = null;
		String atchFileId = "";

		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		if (!files.isEmpty()) {
			result = fileUtil.parseFileInf(files, "BBS_", 0, "", "", "");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		board.setAtchFileId(atchFileId);
		board.setFrstRegisterId(user.getUniqId());
		board.setBbsId(board.getBbsId());

		// board.setNtcrNm(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
		// dummy로 지정됨)
		board.setPassword(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해 dummy로
								// 지정됨)

		board.setNtcrId(user.getId()); // 게시물 통계 집계를 위해 등록자 ID 저장
		board.setNtcrNm(user.getName()); // 게시물 통계 집계를 위해 등록자 Name 저장

		board.setNttCn(unscript(board.getNttCn())); // XSS 방지

		// bbsMngService.insertBoardArticle(board);
		tbBusinessNoticeService.insertBusinessNotice(board);


		//status.setComplete();
		return "redirect:/eplatform/gscc/BoardControll.do?bbsId="+boardVO.getBbsId()+"&bbsAttrbCode=BBSA03";	
    }
	
	/**
	 * @Method Name : bizNoticeView
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 사업공고 게시판 View 화면
	 * @return
	 */
	@RequestMapping(value = "/eplatform/gscc/bizNoticeView.do")
	public String bizNoticeView(@ModelAttribute("searchVO") TbBusinessNoticeBoardVO boardVO, Model model) throws Exception {
		// 조회수 증가 여부 지정
		boardVO.setPlusCount(true);
		boardVO = tbBusinessNoticeService.selectBusinessNotice(boardVO);
		boardVO.setNttCn(boardVO.getNttCn().replaceAll("\r\n", "<br>"));
		model.addAttribute("boardVO", boardVO);
		
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		model.addAttribute("isAuthenticated", isAuthenticated);
		
		return "egovframework/eplatform/gscc/bbs/bizNoticeView";
	}
	

	/**
	 * @Method Name : bizNoticeDelete
	 * @작성일 : 2016. 6. 15.
	 * @변경이력 :
	 * @Method 설명 : 사업공고 DB delete
	 * @return
	 */
	@RequestMapping("/eplatform/gscc/bizNoticeDelete.do")
	public String comBbsDelete(@ModelAttribute("searchVO") TbBusinessNoticeBoardVO boardVO, @ModelAttribute("board") TbBusinessNoticeBoard board, @ModelAttribute("bdMstr") BoardMaster bdMstr, ModelMap model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if(user != null)
			isAuthenticated = user.isHomepageAdmin();

		if (isAuthenticated) {
			board.setLastUpdusrId(user.getUniqId());

			tbBusinessNoticeService.deleteBusinessNotice(board);
		}

		return "redirect:/eplatform/gscc/BoardControll.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
	}
	
	/**
	 * 게시물 수정을 위한 수정페이지로 이동한다.
	 * 
	 * @param TbBusinessNoticeBoardVO
	 * @param vo
	 * @param sessionVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping("/eplatform/gscc/bizNoticeModify.do")
	public String comBbsModify(@ModelAttribute("searchVO") TbBusinessNoticeBoardVO boardVO, ModelMap model) throws Exception {

			
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if(user != null)
			isAuthenticated = user.isHomepageAdmin();
		boardVO.setFrstRegisterId(user.getUniqId());

		BoardMaster master = new BoardMaster();
		BoardMasterVO bmvo = new BoardMasterVO();
		TbBusinessNoticeBoardVO bdvo = new TbBusinessNoticeBoardVO();

		master.setBbsId(boardVO.getBbsId());
		master.setUniqId(user.getUniqId());

		if (isAuthenticated) {
			bmvo = bbsAttrbService.selectBBSMasterInf(master);
			bdvo = tbBusinessNoticeService.selectBusinessNotice(boardVO);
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

		return "egovframework/eplatform/gscc/bbs/bizNoticeModify";
	}

	/**
	 * 게시물에 대한 내용을 수정한다.
	 * 
	 * @param TbBusinessNoticeBoardVO
	 * @param TbBusinessNoticeBoard
	 * @param sessionVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping("/eplatform/gscc/bizNoticeUpdate.do")
	public String comBbsUpdate(final MultipartHttpServletRequest multiRequest, @ModelAttribute("searchVO") TbBusinessNoticeBoardVO boardVO, @ModelAttribute("bdMstr") BoardMaster bdMstr,
			@ModelAttribute("board") TbBusinessNoticeBoard board, BindingResult bindingResult, ModelMap model, SessionStatus status) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if(user != null)
			isAuthenticated = user.isHomepageAdmin();

		String atchFileId = boardVO.getAtchFileId();

		beanValidator.validate(board, bindingResult);
		if (bindingResult.hasErrors()) {

			boardVO.setFrstRegisterId(user.getUniqId());

			BoardMaster master = new BoardMaster();
			BoardMasterVO bmvo = new BoardMasterVO();
			TbBusinessNoticeBoardVO bdvo = new TbBusinessNoticeBoardVO();

			master.setBbsId(boardVO.getBbsId());
			master.setUniqId(user.getUniqId());

			bmvo = bbsAttrbService.selectBBSMasterInf(master);
			bdvo = tbBusinessNoticeService.selectBusinessNotice(boardVO);

			model.addAttribute("result", bdvo);
			model.addAttribute("bdMstr", bmvo);

			return "egovframework/eplatform/gscc/bbs/bizNoticeModify";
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

			board.setNtcrNm(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
									// dummy로 지정됨)
			board.setPassword(""); // dummy 오류 수정 (익명이 아닌 경우 validator 처리를 위해
									// dummy로 지정됨)

			board.setNttCn(unscript(board.getNttCn())); // XSS 방지

			tbBusinessNoticeService.updateBusinessNotice(board);
		}

		return "forward:/eplatform/gscc/BoardControll.do?bbsId=" + boardVO.getBbsId() + "&bbsAttrbCode=BBSA03";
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
     * 첨부파일 변경을 위한 수정페이지로 이동한다.
     *
     * @param fileVO
     * @param atchFileId
     * @param sessionVO
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/eplatform/gscc/selectBizNoticeFileInfsForUpdate.do")
    public String selectFileInfsForUpdate(@ModelAttribute("searchVO") FileVO fileVO, @RequestParam Map<String, Object> commandMap,
	    //SessionVO sessionVO,
	    ModelMap model) throws Exception {

	String atchFileId = (String)commandMap.get("param_atchFileId");

	fileVO.setAtchFileId(atchFileId);

	List<FileVO> result = fileService.selectFileInfs(fileVO);

	model.addAttribute("fileList", result);
	model.addAttribute("updateFlag", "Y");
	model.addAttribute("fileListCnt", result.size());
	model.addAttribute("atchFileId", atchFileId);

	return "egovframework/eplatform/gscc/bbs/bizNoticeFileList";
    }
    
    /**
     * 첨부파일에 대한 목록을 조회한다.
     *
     * @param fileVO
     * @param atchFileId
     * @param sessionVO
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping("/eplatform/gscc/selectBizNoticeFileInfs.do")
    public String selectFileInfs(@ModelAttribute("searchVO") FileVO fileVO, @RequestParam Map<String, Object> commandMap, ModelMap model) throws Exception {
	String atchFileId = (String)commandMap.get("param_atchFileId");

		fileVO.setAtchFileId(atchFileId);
	List<FileVO> result = fileService.selectFileInfs(fileVO);

	model.addAttribute("fileList", result);
	model.addAttribute("updateFlag", "N");
	model.addAttribute("fileListCnt", result.size());
	model.addAttribute("atchFileId", atchFileId);

	return "egovframework/eplatform/gscc/bbs/bizNoticeFileList";
    }
	
}
