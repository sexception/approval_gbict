package egovframework.com.pohangTp.TbDti.web;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.view.json.MappingJacksonJsonView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.pohangTp.TbDti.service.TbDtiDefaultVO;
import egovframework.com.pohangTp.TbDti.service.TbDtiService;
import egovframework.com.pohangTp.TbDti.service.TbDtiVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancDefaultVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.TbSpmg.service.SpmgSupbsnsrecsDefaultVO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgExcelService;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgExcelVO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgSuprealmService;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgSuprealmVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsComListVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsTaskReqstService;
import egovframework.com.pohangTp.company.service.ComtnentrprsmberService;
import egovframework.com.pohangTp.company.service.ComtnentrprsmberVO;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistVO;
import egovframework.com.pohangTp.company.service.TbSpmgtaskService;
import egovframework.com.pohangTp.company.service.TbSpmgtaskVO;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
  * @FileName : TbDtiController.java
  * @Project : gbict
  * @Date : 2016. 10. 27. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 :
  */
@Controller
public class TbDtiController {

	/* 파일 업로드를 위한 부분 */
	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

	@Resource(name = "tbSpmgExcelService")
	protected TbSpmgExcelService tbSpmgExcelService;
		
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	private EgovMessageSource egovMessageSource;
	
	@Resource(name = "ajaxMainView")
	private MappingJacksonJsonView ajaxMainView;
	
	/* 전자정부표준프레임워크 공통 코드 조회 */
	@Resource(name="EgovCmmUseService")
    private EgovCmmUseService cmmUseService;

	@Autowired
	private DefaultBeanValidator beanValidator;
	
	@Resource(name = "tbDtiService")
	protected TbDtiService tbDtiService;
	

	/**
	  * @Method Name : pohangTpTbDtiList
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 10. 27.
	  * @변경이력 : 
	  * @Method 설명 : 수요조사관리 리스트
	  * @param searchVO
	  * @param model
	  * @return
	  * @throws Exception
	  */
	@RequestMapping(value = "/pohangTP/TbDti/tbDtiList.do")
	public String pohangTpTbDtiList(@ModelAttribute("searchVO") TbDtiDefaultVO searchVO, ModelMap model) throws Exception {
	
		// 미인증 사용자에 대한 보안처리		
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		/** 페이징 처리 */		
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());	
		searchVO.setUniqId(user.getUniqId());
		
		List<?> tbDtiList = tbDtiService.selectTbDti(searchVO);		
		model.addAttribute("resultList", tbDtiList);

		int totCnt = tbDtiService.selectTbDti_cnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("total", tbDtiService.selectTbDti_totalCnt());
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("searchVO", searchVO);		
		
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM202");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode202", listComCode);
		
		return "egovframework/pohangTP/TbDti/tbDtiList";
	}
	
	
	/**
	  * @Method Name : pohangTpTbDtiWrite
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 10. 27.
	  * @변경이력 : 
	  * @Method 설명 :수요조사관리 등록/수정 화면
	  * @param vo
	  * @param model
	  * @return
	  * @throws Exception
	  */
	@RequestMapping(value = "/pohangTP/TbDti/tbDtiWrite.do")
	public String pohangTpTbDtiWrite(TbDtiVO vo, ModelMap model) throws Exception {
		
		if(vo.getDtiSeq() != null){
			vo = tbDtiService.selectTbDti_detail(vo);
			model.addAttribute("searchVO", vo);
		}
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM202");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode202", listComCode);

		return "egovframework/pohangTP/TbDti/tbDtiWrite";
	}	
	
	
	/**
	  * @Method Name : pohangTpTbDtiInsert
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 10. 27.
	  * @변경이력 : 
	  * @Method 설명 :수요조사관리 insert
	  * @param vo
	  * @param multiRequest
	  * @param model
	  * @return
	  * @throws Exception
	  */
	@RequestMapping(value = "/pohangTP/TbDti/tbDtiInsert.do")		
	public String pohangTpTbDtiInsert(TbDtiVO vo, final MultipartHttpServletRequest multiRequest, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		
		//System.out.println("유저 명 넣기");		
		vo.setCname(user.getName());
		vo.setCorgnztId(user.getOrgnztId());
		vo.setUniqId(user.getUniqId());
		
		/************ 첨부 파일 처리 시작 ******************************/
		// 뷰의 <form>에는 enctype="multipart/form-data" 부분 추가 필요
		// submit을 위한 함수 부분에는 reNameAtchFile() 부분 추가 필요
		// 메소드에 final MultipartHttpServletRequest multiRequest 있어야 됨
		// 쓰기할 때는 아래의 내용은  null
		List<FileVO> result = null;
		String atchFileId = "";

		
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		
		// 첨부 파일이 있을 때만 동작
		if (!files.isEmpty()) {			
		/* 첨부로 등록된 파일에 대한 정보를 얻는 부분 */
			result = fileUtil.parseFileInf(files, "BSNS_", 0, "", "", "portal");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		
		// 테이블에 첨부 파일 관련 정보를 넣어준다.	
		vo.setAtchFileId(atchFileId);
		/************ 첨부 파일 처리 끝 ******************************/		
		
		vo.setDtiCn(unscript(vo.getDtiCn()) );
		
		if(vo.getDtiSeq() != null){
			tbDtiService.updateTbDti(vo);
			return "forward:/pohangTP/TbDti/tbDtiList.do";
		}else{
			vo.setSanctnCode("01");
			tbDtiService.insertTbDti(vo);		
			return "redirect:/pohangTP/TbDti/tbDtiList.do?dtiSeq" + vo.getDtiSeq();
		}
	}
	

	/**
	  * @Method Name : pohangTpTbDtiView
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 10. 27.
	  * @변경이력 : 
	  * @Method 설명 :수요조사관리 상세보기
	  * @param vo
	  * @param model
	  * @return
	  * @throws Exception
	  */
	@RequestMapping(value = "/pohangTP/TbDti/tbDtiView.do")	
	public String pohangTpTbDtiView(TbDtiVO vo, ModelMap model) throws Exception {
			
		//미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !loginVO.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
	
		/* view와 modify의 내용 불러오기는 동일 */
		TbDtiVO tbDtiVo = tbDtiService.selectTbDti_detail(vo);
		
		if(tbDtiVo.getDtiCn() != null){
			tbDtiVo.setDtiCn(tbDtiVo.getDtiCn().replaceAll("\r\n","<br/>"));
		}
		vo.setUniqId(loginVO.getUniqId());
		model.addAttribute("searchVO", tbDtiVo);
	
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM202");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode202", listComCode);
			
		return "egovframework/pohangTP/TbDti/tbDtiView";
	}
	
	
	@RequestMapping(value = "/pohangTP/TbDti/tbDtiDelete.do")
	public String pohangTpTbDtiDelete(TbDtiVO vo, ModelMap model) throws Exception {
		
		tbDtiService.deleteTbDti(vo);

		return "forward:/pohangTP/TbDti/tbDtiList.do";
	}	
	
	
	/*
	* 작성일 : 20160831 
	* 작성자 : 채종욱
	* 목적 : xss 방지 처리 
	* 변경내용 : 
	*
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