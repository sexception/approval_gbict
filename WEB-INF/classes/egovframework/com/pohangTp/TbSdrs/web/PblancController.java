package egovframework.com.pohangTp.TbSdrs.web;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.view.json.MappingJacksonJsonView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cmm.util.SubWidthReplace;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancDefaultVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancVO;
import egovframework.com.uat.uia.service.EgovLoginService;
import egovframework.com.uss.olp.qmc.service.EgovQustnrManageService;
import egovframework.com.uss.umt.service.UserManageVO;
import egovframework.com.utl.fcc.service.EgovStringUtil;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * @FileName : PohangTPPblancController.java
 * @Project : gbict
 * @Date : 2016. 8. 1.
 * @작성자 : "JeonHanSeok"
 * @변경이력 :
 * @프로그램 설명 :
 */
@Controller
public class PblancController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "SubWidthReplace")
	SubWidthReplace subWidthReplace;

	/** EgovLoginService */
	@Resource(name = "loginService")
	private EgovLoginService loginService;

	@Resource(name = "egovQustnrManageService")
	private EgovQustnrManageService egovQustnrManageService;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	@Resource(name = "tbSdrsPblancService")
	protected TbSdrsPblancService tbSdrsPblancService;

	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

	@Resource(name = "ajaxMainView")
	private MappingJacksonJsonView ajaxMainView;
	
	@Autowired
	private DefaultBeanValidator beanValidator;

	/**
	 * @Method Name : pohangTpPblancList
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 리스트페이지
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/pblancList.do")
	public String pohangTpPblancList(@ModelAttribute("searchVO") TbSdrsPblancDefaultVO searchVO, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		LoginVO loginvo = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		searchVO.setUniqId(loginvo.getUniqId());
		
		/** EgovPropertyService.sample */
		searchVO.setPageUnit(searchVO.getPageUnit());
		searchVO.setPageSize(propertiesService.getInt("pageSize"));

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());
		
		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		List<?> tbPriceList = tbSdrsPblancService.selectTbSdrsPblanc_S(searchVO);
		model.addAttribute("resultList", tbPriceList);

		int totCnt = tbSdrsPblancService.selectTbSdrsPblanc_cnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("total", tbSdrsPblancService.selectTbSdrsPblanc_totalCnt());
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("searchVO", searchVO);

		return "egovframework/pohangTP/TbSdrs/pblancList";
	}

	/**
	 * @Method Name : pohangTpPopupPblancList
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 4.
	 * @변경이력 :
	 * @Method 설명 :연구성과 공고정보 리스트페이지(팝업)
	 * @param searchVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/popupPblancList.do")
	public String pohangTpPopupPblancList(TbSdrsPblancDefaultVO searchVO, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		LoginVO loginvo = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		searchVO.setUniqId(loginvo.getUniqId());

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		List<?> tbPriceList = tbSdrsPblancService.selectTbSdrsPblancPopup(searchVO);
		model.addAttribute("resultList", tbPriceList);

		int totCnt = tbSdrsPblancService.selectTbSdrsPblancPopup_cnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("searchVO", searchVO);

		return "egovframework/pohangTP/TbSdrs/popupPblanc";
	}

	/**
	 * @Method Name : pohangTpPblancWrite
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 글 등록화면
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/pblancWrite.do")
	public String pohangTpPblancWrite(ModelMap model) throws Exception {
	
		Calendar oCalendar = Calendar.getInstance();
		//String year = String.valueOf(oCalendar.get(Calendar.YEAR));
		ArrayList<String> yearString = new ArrayList<String>();
		for(int i = oCalendar.get(Calendar.YEAR) - 8; i <= oCalendar.get(Calendar.YEAR) + 8; i++ )
			yearString.add(String.valueOf(i));
		model.addAttribute("yearString", yearString);
		model.addAttribute("year", oCalendar.get(Calendar.YEAR));
		
		return "egovframework/pohangTP/TbSdrs/pblancWrite";
	}

	/**
	 * @Method Name : pohangTpPblancInsert
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 DB등록
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/pblancInsert.do")
	public String pohangTpPblancInsert(TbSdrsPblancVO vo
			   						  , final MultipartHttpServletRequest multiRequest
			   						  , ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		LoginVO loginvo = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		vo.setEsntlId(loginvo.getUniqId());
		List<FileVO> result = null;
		String atchFileId = "";
		
		//첨부파일 저장
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		
		if (!files.isEmpty()) {
			result = fileUtil.parseFileInf(files, "PTR_", 0, "", "", "portal");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		vo.setAtchFileId(atchFileId);
		vo.setCname(user.getName());
		vo.setSanctnCode("01");
		tbSdrsPblancService.insertTbSdrsPblanc(vo);
		model.addAttribute("total", tbSdrsPblancService.selectTbSdrsPblanc_totalCnt());
		return "redirect:/pohangTP/TbSdrs/pblancList.do";
	}

	/**
	 * @Method Name : pohangTpPblancView
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 게시물 상세정보
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/pblancView.do")
	public String pohangTpPblancView(TbSdrsPblancVO vo, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		TbSdrsPblancVO tbSdrsPblancVO = tbSdrsPblancService.selectTbSdrsPblanc_Detail(vo);
		model.addAttribute("tbSdrsPblancVO", tbSdrsPblancVO);
		model.addAttribute("total", tbSdrsPblancService.selectTbSdrsPblanc_totalCnt());
		model.addAttribute("searchVO", vo);
		return "egovframework/pohangTP/TbSdrs/pblancView";
	}

	/**
	 * @Method Name : pohangTpPblancModify
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 글 수정 화면
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/pblancModify.do")
	public String pohangTpPblancModify(TbSdrsPblancVO vo, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}		
		
		System.out.println("Modify controller 시작");
		
		TbSdrsPblancVO tbSdrsPblancVO = tbSdrsPblancService.selectTbSdrsPblanc_Detail(vo);
		model.addAttribute("tbSdrsPblancVO", tbSdrsPblancVO);
		model.addAttribute("total", tbSdrsPblancService.selectTbSdrsPblanc_totalCnt());
		return "egovframework/pohangTP/TbSdrs/pblancModify";
	}

	/**
	 * @Method Name : pohangTpPblancSave
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 글 수정 저장
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/pblancSave.do")
	public String pohangTpPblancSave(TbSdrsPblancVO vo
									, final MultipartHttpServletRequest multiRequest
									, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		String atchFileId = vo.getAtchFileId();
		
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		if (!files.isEmpty()) {
			if ("".equals(atchFileId)) {
				List<FileVO> result = fileUtil.parseFileInf(files, "PTR_", 0, atchFileId, "", "portal");
				atchFileId = fileMngService.insertFileInfs(result);
				vo.setAtchFileId(atchFileId);
			} else {
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(atchFileId);
				int cnt = fileMngService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "PTR_", cnt, atchFileId, "", "portal");
				fileMngService.updateFileInfs(_result);
			}
		}
		vo.setSanctnCode("01");
		
		tbSdrsPblancService.modifyTbSdrsPblanc_S(vo);
		return "redirect:/pohangTP/TbSdrs/pblancList.do";
	}

	/**
	 * @Method Name : pohangTpPblancDelete
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 게시물 삭제
	 * @param model
	 * @return
	 * @throws Exception
	 */

	@RequestMapping(value = "/pohangTP/TbSdrs/pblancDelete.do")
	public String pohangTpPblancDelete(TbSdrsPblancVO vo, ModelMap model) throws Exception {
		tbSdrsPblancService.deleteTbSdrsPblanc_S(vo);			
		return "redirect:/pohangTP/TbSdrs/pblancList.do";
	}
	
}