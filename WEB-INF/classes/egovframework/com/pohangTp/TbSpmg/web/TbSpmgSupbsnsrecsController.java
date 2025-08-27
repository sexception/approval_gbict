package egovframework.com.pohangTp.TbSpmg.web;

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
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cmm.util.SubWidthReplace;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgProgressiveVO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgSuprealmVO;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistService;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistVO;
import egovframework.com.pohangTp.company.service.TbSpmgsupbsnsrecsDefaultVO;
import egovframework.com.pohangTp.company.service.TbSpmgsupbsnsrecsService;
import egovframework.com.pohangTp.company.service.TbSpmgsupbsnsrecsVO;
import egovframework.com.pohangTp.company.service.TbSpmgtaskVO;
import egovframework.com.uat.uia.service.EgovLoginService;
import egovframework.com.uss.olp.qmc.service.EgovQustnrManageService;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * @FileName : TbSpmgSupbsnsrecsController.java
 * @Project : gbict
 * @최초작성일 : 20160830
 * @작성자 : 채종욱"
 * @변경이력 :
 * @프로그램 설명: 접수현환을 관리하기 위한 Controller
 */
@Controller
public class TbSpmgSupbsnsrecsController {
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

	@Resource(name = "tbSpmgsupbsnsrecsService")
	private TbSpmgsupbsnsrecsService tbSpmgsupbsnsrecsService;

	@Resource(name = "bsnspblancService")
	private BsnspblancService bsnspblancService;

	@Resource(name = "tbSpmgcomlistService")
	private TbSpmgcomlistService tbSpmgcomlistService;

	/** cmmUseService */
	@Resource(name = "EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	/**
	 * @Method Name : pohangTpTbSpmgSupbsnsrecsList
	 * @작성자 : 채종욱
	 * @작성일 : 20160830
	 * @변경이력 :
	 * @Method : 지원사업 관리 관련 자료 리스트
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/relateData/tbSpmgSupbsnsrecsList.do")
	public String pohangTpTbSpmgSupbsnsrecsList(@ModelAttribute("searchVO") TbSpmgsupbsnsrecsVO searchVO, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		BsnspblancVO bsnspblancVO = new BsnspblancVO();
		bsnspblancVO.setBsnsPblanc(searchVO.getBsnsPblanc());
		bsnspblancVO = bsnspblancService.selectBsnspblanc_Detail(bsnspblancVO);

		model.addAttribute("bsnspblancVO", bsnspblancVO);

		ComDefaultCodeVO vo = new ComDefaultCodeVO();
		vo.setCodeId("com202");
		List<?> status_result = cmmUseService.selectCmmCodeDetail(vo);
		model.addAttribute("status_result", status_result);

		/** 페이징 처리 */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		model.addAttribute("tbSpmgsupbsnsrecsVO", tbSpmgsupbsnsrecsService.selectTbSpmgsupbsnsrecsList(searchVO));

		int totCnt = tbSpmgsupbsnsrecsService.selectTbSpmgsupbsnsrecsListTotCnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("searchVO", searchVO);

		return "egovframework/pohangTP/TbSpmg/relateData/tbSpmgSupbsnsrecsList";

	}

	/**
	 * @Method Name : pohangTpTbSpmgSupbsnsrecsWrite
	 * @작성자 : 채종욱
	 * @작성일 : 20160830
	 * @변경이력 :
	 * @Method : 지원사업 관리 관련 자료 쓰기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/relateData/tbSpmgSupbsnsrecsWrite.do")
	public String pohangTpTbSpmgSupbsnsrecsWrite(TbSpmgProgressiveVO searchVO, TbSpmgsupbsnsrecsVO tbSpmgsupbsnsrecsVO, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		BsnspblancVO bsnspblancVO = new BsnspblancVO();
		bsnspblancVO.setBsnsPblanc(searchVO.getBsnsPblanc());
		bsnspblancVO = bsnspblancService.selectBsnspblanc_Detail(bsnspblancVO);
		String pageTp = tbSpmgsupbsnsrecsVO.getPageTp();
		
		model.addAttribute("bsnspblancVO", bsnspblancVO);

		ComDefaultCodeVO vo = new ComDefaultCodeVO();
		vo.setCodeId("com202");
		List<?> status_result = cmmUseService.selectCmmCodeDetail(vo);
		model.addAttribute("status_result", status_result);

		if (tbSpmgsupbsnsrecsVO.getRecsSeq() != null) {
			tbSpmgsupbsnsrecsVO = tbSpmgsupbsnsrecsService.selectTbSpmgsupbsnsrecs(tbSpmgsupbsnsrecsVO);
			//tbSpmgsupbsnsrecsVO.setCn(tbSpmgsupbsnsrecsVO.getCn().replaceAll("\r\n", "<br>"));
			tbSpmgsupbsnsrecsVO.setPageTp(pageTp);
			model.addAttribute("tbSpmgsupbsnsrecsVO", tbSpmgsupbsnsrecsVO);
			model.addAttribute("searchVO", tbSpmgsupbsnsrecsVO);
			return "egovframework/pohangTP/TbSpmg/relateData/tbSpmgSupbsnsrecsModify";
		}
		tbSpmgsupbsnsrecsVO.setPageTp(pageTp);
		model.addAttribute("searchVO", tbSpmgsupbsnsrecsVO);
		model.addAttribute("tbSpmgsupbsnsrecsVO", tbSpmgsupbsnsrecsVO);
		return "egovframework/pohangTP/TbSpmg/relateData/tbSpmgSupbsnsrecsWrite";

	}

	@RequestMapping(value = "/pohangTp/TbSpmg/relateData/tbSpmgSupbsnsrecsInsert.do")
	public String tbSpmgSupbsnsrecsInsert(@ModelAttribute("tbSpmgsupbsnsrecsVO") TbSpmgsupbsnsrecsVO tbSpmgsupbsnsrecsVO, final MultipartHttpServletRequest multiRequest, ModelMap model)
			throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		List<FileVO> result = null;
		String atchFileId = "";

		// 첨부파일 저장
		final Map<String, MultipartFile> files = multiRequest.getFileMap();

		if (!files.isEmpty()) {
			result = fileUtil.parseFileInf(files, "PTR_", 0, "", "", "portal");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		TbSpmgProgressiveVO searchVO = new TbSpmgProgressiveVO();
		searchVO.setBsnsPblanc(tbSpmgsupbsnsrecsVO.getBsnsPblanc());
		model.addAttribute("searchVO", searchVO);
		tbSpmgsupbsnsrecsVO.setAtchFileId(atchFileId);

		tbSpmgsupbsnsrecsVO.setCid(user.getUniqId());
		tbSpmgsupbsnsrecsVO.setCname(user.getName());

		if (tbSpmgsupbsnsrecsVO.getNotice() == null) {
			tbSpmgsupbsnsrecsVO.setNotice("0");
		}

		tbSpmgsupbsnsrecsService.insertTbSpmgsupbsnsrecs(tbSpmgsupbsnsrecsVO);

		return "redirect:/pohangTp/TbSpmg/relateData/tbSpmgSupbsnsrecsList.do?bsnsPblanc=" + searchVO.getBsnsPblanc() + "&pageTp=" + tbSpmgsupbsnsrecsVO.getPageTp();
	}

	/**
	 * @Method Name : pohangTpTbSpmgSupbsnsrecsView
	 * @작성자 : 채종욱
	 * @작성일 : 20160830
	 * @변경이력 :
	 * @Method : 지원사업 관리 관련 자료 보기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/relateData/tbSpmgSupbsnsrecsView.do")
	public String pohangTpTbSpmgSupbsnsrecsView(@ModelAttribute("searchVO")TbSpmgsupbsnsrecsVO tbSpmgsupbsnsrecsVO, ModelMap model) throws Exception {
		
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		String pageTp = tbSpmgsupbsnsrecsVO.getPageTp();
		tbSpmgsupbsnsrecsVO.setPlusCount(true);
		tbSpmgsupbsnsrecsVO = tbSpmgsupbsnsrecsService.selectTbSpmgsupbsnsrecs(tbSpmgsupbsnsrecsVO);
		tbSpmgsupbsnsrecsVO.setCn(tbSpmgsupbsnsrecsVO.getCn().replaceAll("\r\n", "<br>"));
		tbSpmgsupbsnsrecsVO.setPageTp(pageTp);
		model.addAttribute("searchVO", tbSpmgsupbsnsrecsVO);

		BsnspblancVO bsnspblancVO = new BsnspblancVO();
		bsnspblancVO.setBsnsPblanc(tbSpmgsupbsnsrecsVO.getBsnsPblanc());
		bsnspblancVO = bsnspblancService.selectBsnspblanc_Detail(bsnspblancVO);
		model.addAttribute("bsnspblancVO", bsnspblancVO);

		ComDefaultCodeVO vo = new ComDefaultCodeVO();
		vo.setCodeId("com202");
		List<?> status_result = cmmUseService.selectCmmCodeDetail(vo);
		model.addAttribute("status_result", status_result);
		model.addAttribute("uniqId", user.getUniqId());

		return "egovframework/pohangTP/TbSpmg/relateData/tbSpmgSupbsnsrecsView";

	}

	@RequestMapping(value = "/pohangTp/TbSpmg/relateData/tbSpmgSupbsnsrecsUpdate.do")
	public String tbSpmgSupbsnsrecsUpdate(TbSpmgsupbsnsrecsVO tbSpmgsupbsnsrecsVO, final MultipartHttpServletRequest multiRequest, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/company/companyLogin";
		}

		String atchFileId = tbSpmgsupbsnsrecsVO.getAtchFileId();
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		if (!files.isEmpty()) {
			if ("".equals(atchFileId)) {
				List<FileVO> result = fileUtil.parseFileInf(files, "BBS_", 0, atchFileId, "", "portal");
				atchFileId = fileMngService.insertFileInfs(result);
				tbSpmgsupbsnsrecsVO.setAtchFileId(atchFileId);
			} else {
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(atchFileId);
				int cnt = fileMngService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "BBS_", cnt, atchFileId, "", "portal");
				fileMngService.updateFileInfs(_result);
			}
		}
		if(tbSpmgsupbsnsrecsVO.getNotice() == null){
			tbSpmgsupbsnsrecsVO.setNotice("0");
		}
		tbSpmgsupbsnsrecsVO.setCname(user.getName());
		tbSpmgsupbsnsrecsVO.setCid(user.getUniqId());
		tbSpmgsupbsnsrecsService.updateTbSpmgsupbsnsrecs(tbSpmgsupbsnsrecsVO);

		return "redirect:/pohangTp/TbSpmg/relateData/tbSpmgSupbsnsrecsList.do?bsnsPblanc=" + tbSpmgsupbsnsrecsVO.getBsnsPblanc() + "&pageTp=" + tbSpmgsupbsnsrecsVO.getPageTp();
	}

	/**
	 * @Method Name : pohangTpTbSpmgSupbsnsrecsDelete
	 * @작성자 : 채종욱
	 * @작성일 : 20160830
	 * @변경이력 :
	 * @Method : 지원사업 관리 관련 자료 삭제
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/relateData/tbSpmgSupbsnsrecsDelete.do")
	public String pohangTpTbSpmgSupbsnsrecsDelete(TbSpmgsupbsnsrecsVO tbSpmgsupbsnsrecsVO, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		model.addAttribute("searchVO", tbSpmgsupbsnsrecsVO);
		tbSpmgsupbsnsrecsService.deleteTbSpmgsupbsnsrecs(tbSpmgsupbsnsrecsVO);

		return "redirect:/pohangTp/TbSpmg/relateData/tbSpmgSupbsnsrecsList.do?bsnsPblanc=" + tbSpmgsupbsnsrecsVO.getBsnsPblanc() + "&pageTp=" + tbSpmgsupbsnsrecsVO.getPageTp();

	}
}
