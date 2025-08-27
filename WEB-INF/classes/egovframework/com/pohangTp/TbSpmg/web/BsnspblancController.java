package egovframework.com.pohangTp.TbSpmg.web;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.GregorianCalendar;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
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
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsComListVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsTaskReqstService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancDefaultVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.TbSpmg.service.TbBsnsProgressCmtVO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgExcelService;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgExcelVO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgSuprealmService;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgSuprealmVO;
import egovframework.com.pohangTp.company.service.ComtnentrprsmberService;
import egovframework.com.pohangTp.company.service.TbSpmgtaskService;
import egovframework.com.pohangTp.company.service.TbSpmgtaskVO;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
* @FileName : bsnsplancController.java
* @Project : gbict
* @최초작성일 : 20160810
* @작성자 : 채종욱"
* @변경이력 : 
* 20160818 채종욱 연구성과의 과제를 가져오기 위해서
* 20160822 지원분야를 입력,수정, 삭제 추가
* 20160823 지원사업 상세정보에서 지원분야 보기 추가 
* 20160831 view에 메모 내용 줄 바꿈 추가
* 20160901 수정 화면에 사업상태 코드화 추가
* 20160902 지원사업 유형 등록 변경
* @프로그램 설명: 공고 관리를 관리하기 위한 Controller
*/
@Controller
public class BsnspblancController {
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	/* 파일 업로드를 위한 부분 */
	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

	/* 연구 성과 - 공고 불러오기 */
	@Resource(name = "bsnspblancService")
	protected BsnspblancService bsnspblancService;
	
	/* 연구 성과 - 지원 유형 불러오기 */
	@Resource(name = "tbSpmgSuprealmService")
	protected TbSpmgSuprealmService tbSpmgSuprealmService;
	
	/* 연구 성과 - 과제 불러오기 */
	@Resource(name = "tbSpmgtaskService")
	protected TbSpmgtaskService tbSpmgtaskService;
	
	@Resource(name = "tbSpmgExcelService")
	protected TbSpmgExcelService tbSpmgExcelService;
	
	@Resource(name = "comtnentrprsmberService")
	private ComtnentrprsmberService comtnentrprsmberService;
	
	@Resource(name = "ajaxMainView")
	private MappingJacksonJsonView ajaxMainView;
	
	/**	  
	 * 날짜: 20160818 
	 * 작성자: 채종욱  
	 * 목적: 연구사업 - 과제관리의 리스트를 가져와서 팝업을 보이기 위해서 서비스 추가
	 * 변경내용:
	 */	
	@Resource(name = "tbSdrsTaskReqstService")
	protected TbSdrsTaskReqstService tbSdrsTaskReqstService;
	
	/* 전자정부표준프레임워크 공통 코드 조회 */
	@Resource(name="EgovCmmUseService")
    private EgovCmmUseService cmmUseService;

	@Autowired
	private DefaultBeanValidator beanValidator;
	
	/**
	 * @Method Name : pohangTpBsnsplancList
	 * @작성자 : 채종욱
	 * @작성일 : 20160810
	 * @변경이력 :
	 * 20160812 불러오기 동작, 페이징 동작 작업 완료
	 * @Method : 지원사업공고 관리 리스트 보기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsplancList{pageTp}.do")
	public String pohangTpBsnsplancList(@ModelAttribute("searchVO") BsnspblancDefaultVO searchVO, @PathVariable("pageTp") String pageTp, ModelMap model) throws Exception {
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
		searchVO.setPageTp(pageTp);
		searchVO.setUniqId(user.getUniqId());
		
		if(pageTp.equals("03")){
			List<?> tbPriceList = bsnspblancService.selectBsnspblanc_progres(searchVO);		
			model.addAttribute("resultList", tbPriceList);

			int totCnt = bsnspblancService.selectBsnspblanc_progres_cnt(searchVO);
			paginationInfo.setTotalRecordCount(totCnt);
			model.addAttribute("paginationInfo", paginationInfo);
			model.addAttribute("searchVO", searchVO);		
			
			return "egovframework/pohangTP/TbSpmg/progressive/tbSpmgTaskProgressList";
		}
		if(pageTp.equals("04")){
			List<?> tbPriceList = bsnspblancService.selectBsnspblanc_complt(searchVO);		
			model.addAttribute("resultList", tbPriceList);

			int totCnt = bsnspblancService.selectBsnspblanc_complt_cnt(searchVO);
			paginationInfo.setTotalRecordCount(totCnt);
			model.addAttribute("paginationInfo", paginationInfo);
			model.addAttribute("searchVO", searchVO);		
			
			return "egovframework/pohangTP/TbSpmg/businessResult/bsnsplancComptlList";
		}
		
		List<?> tbPriceList = bsnspblancService.selectBsnspblanc_S(searchVO);		
		model.addAttribute("resultList", tbPriceList);

		int totCnt = bsnspblancService.selectBsnspblanc_cnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("total", bsnspblancService.selectBsnspblanc_totalCnt());
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("searchVO", searchVO);		
		
		/*
		* 작성일 : 20160901 
		* 작성자 : 채종욱
		* 목적 : 사업상태 코드화 적용
		* 변경내용 : 
		*  
		*/
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM202");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode202", listComCode);
		
		return "egovframework/pohangTP/TbSpmg/bsnsplancList";
	}
	
	/**
	 * @Method Name : pohangTpBsnsplancWrite
	 * @작성자 : 채종욱
	 * @작성일 : 20160810
	 * @변경이력 :
	 * @Method 설명 : 지원사업공고관리 등록 화면 가기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsplancWrite.do")
	public String pohangTpBsnsplancWrite(BsnspblancVO vo, ModelMap model) throws Exception {
		
		// 20160815 채종욱 쓰기 화면에도 총 공고 수가 있어서 삽입
		model.addAttribute("total", bsnspblancService.selectBsnspblanc_totalCnt());
		
		/*
		* 작성일 : 20160901 
		* 작성자 : 채종욱
		* 목적 : 사업상태 코드화 적용
		* 변경내용 : 
		*  
		*/
		if(vo.getBsnsPblanc() != null){
			vo = bsnspblancService.selectBsnspblanc_Detail(vo);
			model.addAttribute("searchVO", vo);
		}
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM202");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode202", listComCode);

		return "egovframework/pohangTP/TbSpmg/bsnsplancWrite";
	}	
	
	/**
	 * @Method Name : pohangTpBsnsplancInsert
	 * @작성자 : 채종욱
	 * @작성일 : 20160810
	 * @변경이력 : 
	 *  20160815 채종욱  insert 구현 
	 * @Method 설명 : 지원사업공고관리 Insert 처리
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsplancInsert.do")		
	public String pohangTpBsnsplancInsert( BsnspblancVO vo,@ModelAttribute("tbBsnsProgressCmtVO") TbBsnsProgressCmtVO tbBsnsProgressCmtVO, final MultipartHttpServletRequest multiRequest, ModelMap model) throws Exception {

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
			/*
			* 작성일 : 20160831 
			* 작성자 : 채종욱
			* 목적 : 파일 업로드 
			* 변경내용 : 
			*  1. 지원사업 공고 관리를 위한 부분이라 파일 앞 key를 BSNS_를 붙임
			*  2. portal 플더에 저장하도록 설정
			*/
			/* 첨부로 등록된 파일에 대한 정보를 얻는 부분 */
			result = fileUtil.parseFileInf(files, "BSNS_", 0, "", "", "portal");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		
		// 테이블에 첨부 파일 관련 정보를 넣어준다.	
		vo.setAtchFileId(atchFileId);
		/************ 첨부 파일 처리 끝 ******************************/		
		
		/* 
		* 날짜 : 20160831
		* 작성자 : 채종욱
		* 목적 : 저장할 때 xss(Cross-site scripting)  방지
		* 변경내용 :			
		*   
		*/		
		vo.setPblancCn( unscript(vo.getPblancCn()) );
		
		if(vo.getBsnsPblanc() != null){
			bsnspblancService.updateBsnspblanc_S(vo);
			return "redirect:/pohangTp/TbSpmg/tbSpmgSuprealmWrite.do?bsnsPblanc" + vo.getBsnsPblanc();
		}else{
			vo.setSanctnCode("01");
			BigDecimal bsnsPblanc = bsnspblancService.insertBsnspblanc(vo);
			for(int i=0;i<tbBsnsProgressCmtVO.getTbBsnsProgressCmtVOList().size();i++){
				TbBsnsProgressCmtVO tmp = new TbBsnsProgressCmtVO();
				tmp =tbBsnsProgressCmtVO.getTbBsnsProgressCmtVOList().get(i);
				if(tmp.getComment() != null && !tmp.getComment().isEmpty()){
					tmp.setBsnsPblanc(bsnsPblanc);
					tmp.setBsnsName(vo.getBsnsName());
					bsnspblancService.insertBsnsProgressCmt(tmp);
				}
				
			}			
			model.addAttribute("bsnsPblanc", vo.getBsnsPblanc());
			return "redirect:/pohangTp/TbSpmg/tbSpmgSuprealmWrite.do?bsnsPblanc" + bsnsPblanc;
		}
	}
	
	/**
	 * @Method Name : pohangTpBsnsplancView
	 * @작성자 : 채종욱
	 * @작성일 : 20160810
	 * @변경이력 : 20160823 지원사업상세정보에 지원분야 표시
	 * @Method 설명 : 지원사업공고관리 뷰 처리 및 화면 바로가기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsplancView.do")
	public String pohangTpPblancView(@ModelAttribute("searchVO")BsnspblancVO searchVO, ModelMap model) throws Exception {
			
		//미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !loginVO.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		// 20160823 채종욱 파라미터를 가지고 오는 부분 추가
		BigDecimal bsnsPblanc = searchVO.getBsnsPblanc();		
		
		/* view와 modify의 내용 불러오기는 동일 */
		BsnspblancVO bsnspblancVO = bsnspblancService.selectBsnspblanc_Detail(searchVO);
		
		/* 
		* 날짜 : 20160831
		* 작성자 : 채종욱
		* 목적 : 줄바꿈 처리
		* 변경내용 :			
		*   
		*/
		if(bsnspblancVO != null){
			bsnspblancVO.setPblancCn(bsnspblancVO.getPblancCn().replaceAll("\r\n","<br/>"));
		}
		bsnspblancVO.setPageTp(searchVO.getPageTp());
		bsnspblancVO.setUniqId(loginVO.getUniqId());
		model.addAttribute("bsnspblancVO", bsnspblancVO);
		model.addAttribute("searchVO", searchVO);
		model.addAttribute("total", bsnspblancService.selectBsnspblanc_totalCnt());	
		
		/*지원분야  List*/
		List<?> tbSpmgSuprealmVO = tbSpmgSuprealmService.selectTbSpmgSuprealm_s(bsnsPblanc);
		model.addAttribute("tbSpmgSuprealmVO", tbSpmgSuprealmVO);
		TbBsnsProgressCmtVO tbBsnsProgressCmtVO = new TbBsnsProgressCmtVO();
		tbBsnsProgressCmtVO.setBsnsPblanc(bsnsPblanc);
		model.addAttribute("bsnsProgessCmt", bsnspblancService.selectBsnsProgressCmt(tbBsnsProgressCmtVO));
		/*
		* 작성일 : 20160901 
		* 작성자 : 채종욱
		* 목적 : 사업상태 코드화 적용
		* 변경내용 : 
		*  
		*/
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM202");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode202", listComCode);
			
		return "egovframework/pohangTP/TbSpmg/bsnsplancView";
	}
	
	/**
	 * @Method Name : pohangTpPblancViewRecept
	 * @작성자 : 채종욱
	 * @작성일 : 
	 * @변경이력 : 
	 * @Method 설명 : 접수현황 보여주기 
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsplancViewRecept.do")
	public String pohangTpPblancViewRecept(TbSpmgtaskVO tbSpmgTaskVO, ModelMap model) throws Exception {
		
		//미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		/** 페이징 처리 */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(tbSpmgTaskVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(tbSpmgTaskVO.getPageUnit());
		paginationInfo.setPageSize(tbSpmgTaskVO.getPageSize());
		tbSpmgTaskVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		tbSpmgTaskVO.setLastIndex(paginationInfo.getLastRecordIndex());
		tbSpmgTaskVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());		

		List<?> tbSpmgTaskList = tbSpmgtaskService.selectTbSpmgtask_ReceptList(tbSpmgTaskVO);
		model.addAttribute("resultList", tbSpmgTaskList);

		int totCnt = tbSpmgtaskService.selectTbSpmgtask_ReceptList_Cnt(tbSpmgTaskVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("searchVO", tbSpmgTaskVO);
		
		BsnspblancVO bsnspblancVO = new BsnspblancVO();
		bsnspblancVO.setBsnsPblanc(tbSpmgTaskVO.getBsnsPblanc());
		bsnspblancVO = bsnspblancService.selectBsnspblanc_Detail(bsnspblancVO);
		bsnspblancVO.setPageTp(tbSpmgTaskVO.getPageTp());
		model.addAttribute("bsnspblancVO", bsnspblancVO);
		
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM202");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode202", listComCode);
		
		return "egovframework/pohangTP/TbSpmg/task/tbSpmgTaskList";
	}
	
	@RequestMapping(value = "/tbspmg/ReceptListExcelDownload.do")
	public ModelAndView ReceptListExcelDownload(TbSpmgExcelVO tbSpmgExcelVO, ModelMap model) throws Exception {
		
		ModelAndView mv;
		//미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			mv = new ModelAndView("forward:/pohangTp/login.do");
			mv.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			return mv;
		}
		
		List<?> tbSpmgExcelList = tbSpmgExcelService.selectTbSpmgExcelList(tbSpmgExcelVO);
		
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("lists", tbSpmgExcelList);
		map.put("BsnsNum", tbSpmgExcelVO.getBsnsNum());
		map.put("BsnsName", tbSpmgExcelVO.getBsnsName());
		
		return new ModelAndView("receptListExcelView", "categoryMap", map);
	}
	
	
	/**
	 * @Method Name : pohangTpBsnsplancModify
	 * @작성자 : 채종욱
	 * @작성일 : 20160810
	 * @변경이력 : 
	 * @Method 설명 : 지원사업공고관리 Read 및  수정 화면 가기 
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsplancModify.do")
	public String pohangTpBsnsplancModify(BsnspblancVO searchVO, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		BsnspblancVO bsnspblancVO = bsnspblancService.selectBsnspblanc_Detail(searchVO);
		model.addAttribute("bsnspblancVO", bsnspblancVO);
		model.addAttribute("searchVO", searchVO);
		model.addAttribute("total", bsnspblancService.selectBsnspblanc_totalCnt());	
		
		/*
		* 작성일 : 20160901 
		* 작성자 : 채종욱
		* 목적 : 사업상태 코드화 적용
		* 변경내용 : 
		*  
		*/
		TbBsnsProgressCmtVO tbBsnsProgressCmtVO = new TbBsnsProgressCmtVO();
		tbBsnsProgressCmtVO.setBsnsPblanc(searchVO.getBsnsPblanc());
		model.addAttribute("bsnsProgessCmt", bsnspblancService.selectBsnsProgressCmt(tbBsnsProgressCmtVO));
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM202");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode202", listComCode);
		
		return "egovframework/pohangTP/TbSpmg/bsnsplancModify";
	}
	
	/**
	 * @Method Name : pohangTpBsnsplancUpdate
	 * @작성자 : 채종욱
	 * @작성일 : 20160810
	 * @변경이력 :
	 * @Method 설명 : 지원사업공고관리 업데이트 처리 부분
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsplancUpdate.do")
	public String pohangTpBsnsplancUpdate(BsnspblancVO vo,@ModelAttribute("tbBsnsProgressCmtVO")TbBsnsProgressCmtVO tbBsnsProgressCmtVO, final MultipartHttpServletRequest multiRequest, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		/************ 첨부 파일 처리 시작 ******************************/
		// 뷰의 <form>에는 enctype="multipart/form-data" 부분 추가 필요
		// submit을 위한 함수 부분에는 reNameAtchFile() 부분 추가 필요
		// 메소드에 final MultipartHttpServletRequest multiRequest 있어야 됨
		// 수정일 경우는 첨부 파일 아이디를 가지고 온다.
		String atchFileId = vo.getAtchFileId();

		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		
		// 첨부 파일이 있을 때만 동작
		if (!files.isEmpty()) {	
			// 기존 첨부 파일에 대한 처리
			if ("".equals(atchFileId)) {
				List<FileVO> result = fileUtil.parseFileInf(files, "BSNS_", 0, atchFileId, "", "portal");
				atchFileId = fileMngService.insertFileInfs(result);
				vo.setAtchFileId(atchFileId);
			} else {
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(atchFileId);
				int cnt = fileMngService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "BSNS_", cnt, atchFileId, "", "portal");
				fileMngService.updateFileInfs(_result);
			}			
		}
		/************ 첨부 파일 처리 끝 ******************************/		
		
		/* 
		* 날짜 : 20160831
		* 작성자 : 채종욱
		* 목적 : 저장할 때 xss(Cross-site scripting)  방지
		* 변경내용 :			
		*   
		*/		
		vo.setPblancCn( unscript(vo.getPblancCn()) );
				
		/* update 처리 */
		bsnspblancService.updateBsnspblanc_S(vo);
		tbBsnsProgressCmtVO.setBsnsPblanc(vo.getBsnsPblanc());
		bsnspblancService.deleteBsnsProgressCmt(tbBsnsProgressCmtVO);
		for(int i=0;i<tbBsnsProgressCmtVO.getTbBsnsProgressCmtVOList().size();i++){
			TbBsnsProgressCmtVO tmp = new TbBsnsProgressCmtVO();
			tmp =tbBsnsProgressCmtVO.getTbBsnsProgressCmtVOList().get(i);
			if(tmp.getComment() != null && !tmp.getComment().isEmpty()){
				tmp.setBsnsPblanc(vo.getBsnsPblanc());
				tmp.setBsnsName(vo.getBsnsName());
				bsnspblancService.insertBsnsProgressCmt(tmp);
			}
			
		}	
		//return "redirect:/pohangTp/TbSpmg/bsnsplancList.do";
		
		//System.out.println("지원사업seq: " + vo.getBsnsPblanc());
		// 공고 seq를 넣어서 보냄
		model.addAttribute("bsnsPblanc", vo.getBsnsPblanc());
		model.addAttribute("searchVO", vo);
		
		/* 지원 분야 관리로 이동 */
		return "forward:/pohangTp/TbSpmg/tbSpmgSuprealmWrite.do";
	}
	
	/**
	 * @Method Name : pohangTpBsnsplancDelete
	 * @작성자 : 채종욱
	 * @최초작성일 : 20160810
	 * @변경이력 :
	 * @Method 설명 : 지원사업공고관리 삭제 처리 후 리스트 가기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsplancDelete.do")
	public String pohangTpBsnsplancDelete(BsnspblancVO vo, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		bsnspblancService.deleteBsnspblanc_S(vo);		
		
		return "forward:/pohangTp/TbSpmg/bsnsplancList01.do";
	}
	
	/**
	 * @Method Name : 
	 * @작성자 : 채종욱
	 * @최초작성일 : 20160818
	 * @변경이력 :
	 * @Method 설명 :연구 과제 팝업으로 가져오기 
	 * @param 
	 * @return
	 * @throws Exception
	 */		
	@RequestMapping(value = "/pohangTP/TbSpmg/popupTaskRequestList.do")
	public String popupTaskRequestList(@ModelAttribute("searchVO") TbSdrsComListVO searchVO, ModelMap model) throws Exception {		
		// 미인증 사용자에 대한 보안처리
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated  || !loginVO.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		searchVO.setUniqId(loginVO.getUniqId());
		searchVO.setPageTp("09");
		/** paging */
		
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		List<?> tbSdrsTaskReqstList = tbSdrsTaskReqstService.selectTbSdrsTaskReqstList(searchVO);
		model.addAttribute("resultList", tbSdrsTaskReqstList);

		int totCnt = tbSdrsTaskReqstService.selectTbSdrsTaskReqstListCnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		
		model.addAttribute("paginationInfo", paginationInfo);
		
		return "egovframework/pohangTP/TbSpmg/popupTaskRequestList";
	}
	
	/**
	 * @Method Name : pohangTpTbSpmgSuprealmWrite
	 * @작성자 : 채종욱
	 * @최초작성일 : 20160819
	 * @변경이력 :
	 *  작성일 : 20160822
	 *  작성자 : 채종욱
	 *  변경내용 : tbSpmgSuprealm 테이블에서 값을 가져오도록 변경
	 * @Method 설명 : 지원 사업 관리 - 지원 사업 등록 화면  
	 * @param 
	 * @return
	 * @throws Exception
	 */	
	@RequestMapping(value = "/pohangTp/TbSpmg/tbSpmgSuprealmWrite.do")	
	public String pohangTpTbSpmgSuprealmWrite(@ModelAttribute("searchVO")TbSpmgSuprealmVO searchVO, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		// 20160822 채종욱 파라미터를 가지고 오는 부분 추가
		BigDecimal bsnsPblanc = searchVO.getBsnsPblanc();
		
		if (bsnsPblanc != null)
		{
			model.addAttribute("bsnsPblanc", bsnsPblanc);			
			//리스트 가져오기
			//사업정보
			BsnspblancVO bsnspblancVO = new BsnspblancVO();
			bsnspblancVO.setBsnsPblanc(bsnsPblanc);
					
			BsnspblancVO bsnspblancInfo = bsnspblancService.selectBsnspblanc_Detail(bsnspblancVO);
			model.addAttribute("bsnspblancVO", bsnspblancInfo);
			model.addAttribute("total", bsnspblancService.selectBsnspblanc_totalCnt());			
		
			List<?> tbSpmgSuprealmVO = tbSpmgSuprealmService.selectTbSpmgSuprealm_s(bsnsPblanc);
			model.addAttribute("tbSpmgSuprealmVO", tbSpmgSuprealmVO);
			
			// 지원 분야 option selector
			List<?> tbSpmgSuprealmOptionVO = tbSpmgSuprealmService.selectTbSpmgSuprealm_option(bsnsPblanc);
			model.addAttribute("tbSpmgSuprealmOptionVO", tbSpmgSuprealmOptionVO);
		
			//System.out.println("지원사업seq: " + bsnsPblanc);
			//System.out.println("테스트");
		}
		model.addAttribute("searchVO", searchVO);	
		return "egovframework/pohangTP/TbSpmg/suprealmWrite";
	}
	
	/**
	 * @Method Name : pohangTpTbSpmgSuprealmInsert
	 * @작성자 : 채종욱
	 * @최초작성일 : 20160822
	 * @변경이력 :
	 * @Method 설명 : 지원 사업 관리 - 지원 유형 등록  
	 * @param 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/tbSpmgSuprealmInsert.do")
	public String pohangTpTbSpmgSuprealmInsert(			
			   @ModelAttribute("tbSpmgSuprealmVO") TbSpmgSuprealmVO tbSpmgSuprealmVO			
			 ,@ModelAttribute("bsnspblancVO")BsnspblancVO bsnspblancVO, ModelMap model ) throws Exception {
		
		// 미인증 사용자에 대한 보안처리		
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			//return "forward:/pohangTp/login.do";
		}
		
		// 20160823 채종욱 글자에 ,( 콤마) 가 붙는 현상이 있어서 임시적으로 처리
	/*	String supTypeTemp = tbSpmgSuprealmVO.getSupType();
		String supItemTemp = tbSpmgSuprealmVO.getSupItem();
				
		tbSpmgSuprealmVO.setSupType(supTypeTemp.replaceAll(",", "") );
		tbSpmgSuprealmVO.setSupItem(supItemTemp.replaceAll(",", "") );
	*/	
		//지원분야 저장
		tbSpmgSuprealmService.insertTbSpmgSuprealm_S(tbSpmgSuprealmVO);
		
		//리스트 가져오기
		//사업정보
	//	BsnspblancVO bsnspblancVO = new BsnspblancVO();
		bsnspblancVO.setBsnsPblanc(tbSpmgSuprealmVO.getBsnsPblanc());
				
		BsnspblancVO bsnspblancInfo = bsnspblancService.selectBsnspblanc_Detail(bsnspblancVO);
		model.addAttribute("bsnspblancVO", bsnspblancInfo);
		model.addAttribute("total", bsnspblancService.selectBsnspblanc_totalCnt());
	
		//지원분야  List
		List<?> tbSpmgSuprealmResutl = tbSpmgSuprealmService.selectTbSpmgSuprealm_s(tbSpmgSuprealmVO.getBsnsPblanc());
		model.addAttribute("tbSpmgSuprealmVO", tbSpmgSuprealmResutl);
		
		// 지원 분야 option selector
		List<?> tbSpmgSuprealmOptionVO = tbSpmgSuprealmService.selectTbSpmgSuprealm_option(tbSpmgSuprealmVO.getBsnsPblanc());
		model.addAttribute("tbSpmgSuprealmOptionVO", tbSpmgSuprealmOptionVO);
		
		//System.out.println("getBsnsPblanc : " + tbSpmgSuprealmVO.getBsnsPblanc());
		//System.out.println("getSupType : " + tbSpmgSuprealmVO.getSupType());		
		
		//return "redirect:/pohangTp/TbSpmg/bsnsplancView.do?bsnsPblanc=" + bsnspblancVO.getBsnsPblanc() + "&pageTp=02";	
		return "forward:/pohangTp/TbSpmg/bsnsplancList01.do";		
	}
	
	/**
	 * @Method Name : pohangTpTbSpmgSuprealmUpdate
	 * @작성자 : 채종욱
	 * @최초작성일 : 20160822
	 * @변경이력 :
	 * @Method 설명 : 지원 사업 관리 - 지원 유형 수정
	 * @param 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/tbSpmgSuprealmUpdate.do")
	public String pohangTpTbSpmgSuprealmUpdate(
			@ModelAttribute("tbSpmgSuprealmVO") TbSpmgSuprealmVO tbSpmgSuprealmVO
			, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리		
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}	
		
		// 20160823 채종욱 글자에 ,( 콤마) 가 붙는 현상이 있어서 임시적으로 처리
		//String supTypeTemp = vo.getSupType();
		//String supItemTemp = vo.getSupItem();
		
		//vo.setSupType(supTypeTemp.replaceAll(",", "") );
		//vo.setSupItem(supItemTemp.replaceAll(",", "") );	
				
		//System.out.println("확인1 : " + tbSpmgSuprealmVO.getSupType() );
		//System.out.println("확인2 : " + tbSpmgSuprealmVO.getSupItem() );
		
		//update
		tbSpmgSuprealmService.updateTbSpmgSuprealm_s(tbSpmgSuprealmVO);
		
		//리스트 가져오기
		//사업정보
		BsnspblancVO bsnspblancVO = new BsnspblancVO();
		bsnspblancVO.setBsnsPblanc(tbSpmgSuprealmVO.getBsnsPblanc());
								
		BsnspblancVO bsnspblancInfo = bsnspblancService.selectBsnspblanc_Detail(bsnspblancVO);
		model.addAttribute("bsnspblancVO", bsnspblancInfo);
		model.addAttribute("total", bsnspblancService.selectBsnspblanc_totalCnt());
		
		// 지원 분야 option selector
		List<?> tbSpmgSuprealmOptionVO = tbSpmgSuprealmService.selectTbSpmgSuprealm_option(tbSpmgSuprealmVO.getBsnsPblanc());
		model.addAttribute("tbSpmgSuprealmOptionVO", tbSpmgSuprealmOptionVO);
					
		//지원분야  List
		List<?> tbSpmgSuprealmResutl = tbSpmgSuprealmService.selectTbSpmgSuprealm_s(tbSpmgSuprealmVO.getBsnsPblanc());
		model.addAttribute("tbSpmgSuprealmVO", tbSpmgSuprealmResutl);
		
		return "egovframework/pohangTP/TbSpmg/tbSpmgSuprealmWrite";			
		
	}
	
	/**
	 * @Method Name : pohangTpTbSpmgSuprealmDelete
	 * @작성자 : 채종욱
	 * @최초작성일 : 20160822
	 * @변경이력 :
	 * @Method 설명 : 지원 사업 관리 - 지원 유형 삭제  
	 * @param 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/tbSpmgSuprealmDelete.do")
	public String pohangTpTbSpmgSuprealmDelete(TbSpmgSuprealmVO vo, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리		
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		tbSpmgSuprealmService.deleteTbSpmgSuprealm_s(vo);
		
		//리스트 가져오기
		//사업정보
		BsnspblancVO bsnspblancVO = new BsnspblancVO();
		bsnspblancVO.setBsnsPblanc(vo.getBsnsPblanc());		
						
		BsnspblancVO bsnspblancInfo = bsnspblancService.selectBsnspblanc_Detail(bsnspblancVO);
		model.addAttribute("bsnspblancVO", bsnspblancInfo);
		model.addAttribute("total", bsnspblancService.selectBsnspblanc_totalCnt());
			
		//지원분야  List
		List<?> tbSpmgSuprealmResutl = tbSpmgSuprealmService.selectTbSpmgSuprealm_s(vo.getBsnsPblanc());
		model.addAttribute("tbSpmgSuprealmVO", tbSpmgSuprealmResutl);		
		
		// 지원 분야 option selector
		List<?> tbSpmgSuprealmOptionVO = tbSpmgSuprealmService.selectTbSpmgSuprealm_option(vo.getBsnsPblanc());
		model.addAttribute("tbSpmgSuprealmOptionVO", tbSpmgSuprealmOptionVO);
		
		return "egovframework/pohangTP/TbSpmg/tbSpmgSuprealmWrite";			
	}
	

	/**
	 * @Method Name : popupBsnsplancList
	 * @작성자 : 전한석
	 * @작성일 : 20160830
	 * @변경이력 :
	 * @Method : 지원사업공고 관리 리스트 팝업
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/TbSpmg/popupBsnsplancList.do")
	public String popupBsnsplancList(@ModelAttribute("searchVO") BsnspblancDefaultVO searchVO, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		searchVO.setUniqId(loginVO.getUniqId());
		searchVO.setPageTp("09");
		/** 페이징 처리 */		
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());	

		List<?> tbPriceList = bsnspblancService.selectBsnspblanc_S(searchVO);
		model.addAttribute("resultList", tbPriceList);

		int totCnt = bsnspblancService.selectBsnspblanc_cnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("searchVO", searchVO);		

		return "egovframework/pohangTP/TbSpmg/popupBsnsplancList";
	}
	
	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsplancViewCheckAuth.do")
	public ModelAndView bsnsplancViewCheckAuth(BsnspblancVO bsnspblancVO, ModelMap model) throws Exception {
		Map<String, Object> map = new HashMap<String, Object>();
		int res = bsnspblancService.selectBsnspblanc_checkAuth(bsnspblancVO);
		map.put("res", res);
		return new ModelAndView(ajaxMainView, map);

	}
	
	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsProgressCmtViewAll.do")
	public String bsnsProgressCmtViewAll(BsnspblancVO bsnspblancVO,
								@ModelAttribute("tbBsnsProgressCmtVO") TbBsnsProgressCmtVO tbBsnsProgressCmtVO ,
								Model model) throws Exception {
		List<List<?>> lists = new ArrayList<List<?>>();
		List<?> tbBsnsProgressCmtVOList = bsnspblancService.selectBsnsProgressCmtGroupBy();
		for(int i=0;i<tbBsnsProgressCmtVOList.size();i++){
			TbBsnsProgressCmtVO tmp  =  new TbBsnsProgressCmtVO();
			tmp = (TbBsnsProgressCmtVO) tbBsnsProgressCmtVOList.get(i);
			lists.add(bsnspblancService.selectBsnsProgressCmt(tmp));
		}
		model.addAttribute("lists", lists);
		model.addAttribute("bsnsProgessCmt", tbBsnsProgressCmtVOList);
		return "egovframework/pohangTP/TbSpmg/bsnsProgressCmt";

	}
	

	@RequestMapping(value = "/pohangTp/TbSpmg/bsnsProgressCmtView.do")
	public String bsnsProgressCmtView(BsnspblancVO bsnspblancVO,
								@ModelAttribute("tbBsnsProgressCmtVO") TbBsnsProgressCmtVO tbBsnsProgressCmtVO ,
								Model model) throws Exception {
	
		List<TbBsnsProgressCmtVO> voList=  (List<TbBsnsProgressCmtVO>) bsnspblancService.selectBsnsProgressCmt(tbBsnsProgressCmtVO);
		model.addAttribute ("title",voList.get(0).getBsnsName()) ;
		model.addAttribute("bsnsProgessCmt", voList);
		return "egovframework/pohangTP/TbSpmg/bsnsProgressCmtPopup";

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
