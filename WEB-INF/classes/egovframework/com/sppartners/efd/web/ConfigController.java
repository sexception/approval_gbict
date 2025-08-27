package egovframework.com.sppartners.efd.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.adb.service.AdbTreeService;
import egovframework.com.sppartners.adb.vo.AdbTree;
import egovframework.com.sppartners.adb.vo.AdbUserVO;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DocForm;
import egovframework.com.sppartners.efd.service.DocFormSanctnLnVO;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.HwpFileMngUtil;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 전자결재 설정에 대한 controller 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 9. 2.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 2.  임종호         최초 생성
 *
 * </pre>
 */
@Controller
public class ConfigController {
	
	private static Logger LOGGER = LoggerFactory.getLogger(DocForm.class);
	
	@Resource(name="configService")
	private ConfigService configService;
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	// 주소록
	@Resource(name = "adbTreeService")
	private AdbTreeService adbTreeService;
	
	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;
	
	// 첨부파일 관련
	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;
	
	@Resource(name="HwpFileMngUtil")
	private HwpFileMngUtil hwpFileUtil;
	
	
	/** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;
	
	@Autowired
	private DefaultBeanValidator beanValidator;
	
	/**
	 * 설정 - 문서양식관리
	 * 문서양식 정보를 조회한다.
	 * @param docFormVO 문서양식 VO
	 * @param model
	 * @return
	 */
	//@IncludedInfo(name="문서양식관리", listUrl="/efd/DocFormList.do", order=440, gid=40)
	@RequestMapping(value="/efd/config/DocFormList.do")
	public String selectDocFormList(
			@ModelAttribute("searchVO") DocFormVO docFormVO 
			, ModelMap model
			) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		docFormVO.setPageSize(propertiesService.getInt("pageSize"));

		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(docFormVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(docFormVO.getPageUnit());
		paginationInfo.setPageSize(docFormVO.getPageSize());

		docFormVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		docFormVO.setLastIndex(paginationInfo.getLastRecordIndex());
		docFormVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = configService.selectDocFormTotCnt(docFormVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		List<?> docFormList = configService.selectDocFormList(docFormVO);
		model.addAttribute("resultList", docFormList);
		
		return "egovframework/sppartners/efd/config/efdDocFormList";
	}
	
	/**
	 * 설정 - 문서양식관리
	 * 문서양식 상세 정보를 조회한다.
	 * @param docFormVO 문서양식 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/config/DocFormView.do")
	public String selectDocFormDetail(
			@ModelAttribute DocFormVO docFormVO 
			, ModelMap model
			) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		DocFormVO vo = configService.selectDocForm(docFormVO);
		model.addAttribute("result", vo);

		List<?> paramList = configService.selectDocFormParamList(docFormVO);
		model.addAttribute("paramList", paramList);
		
		List<DocFormSanctnLnVO> sanctnLnList = configService.selectDocFormSanctnLnList(docFormVO);
		model.addAttribute("sanctnLnList", sanctnLnList);
		
		return "egovframework/sppartners/efd/config/efdDocFormView";
	}
	
	/**
	 * 설정 - 문서양식관리
	 * 문서양식 등록 폼
	 * @param docFormVO 문서양식 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/config/DocFormRegistView.do")
	public String insertDocFormView(
			@ModelAttribute DocFormVO docFormVO
			, ModelMap model
			) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		//공통코드  문서양식분류 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM101");
    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	CmmnDetailCode code = new CmmnDetailCode();
    	code.setCode("FORM100");
    	code.setCodeNm("전표관리양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM99");
    	code.setCodeNm("수신문서양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM98");
    	code.setCodeNm("공고정보양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM97");
    	code.setCodeNm("공문접수양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM96");
    	code.setCodeNm("공문시행양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM95");
    	code.setCodeNm("지원사업공고양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM94");
    	code.setCodeNm("수요조사양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM93");
    	code.setCodeNm("자금결재양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM92");
    	code.setCodeNm("재직증명서양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM91");
    	code.setCodeNm("경력증명서양식");
    	listComCode.add(code);
    	model.addAttribute("formTy", listComCode);
    	
    	
    	ComDefaultCodeVO voSanctnTy = new ComDefaultCodeVO();
    	voSanctnTy = new ComDefaultCodeVO();
    	voSanctnTy.setCodeId("COM104");
    	List<?> listSanctnTy = cmmUseService.selectCmmCodeDetail(voSanctnTy);
    	model.addAttribute("sanctnTy", listSanctnTy);
    	
    	ComDefaultCodeVO voRspofc = new ComDefaultCodeVO();
    	voRspofc = new ComDefaultCodeVO();
    	voRspofc.setCodeId("RSPOFC");
    	List<?> listSRspofc = cmmUseService.selectCmmCodeDetail(voRspofc);
    	model.addAttribute("rspofcId", listSRspofc);
    	
		return "egovframework/sppartners/efd/config/efdDocFormRegist";
	}
	
	/**
	 * 설정 - 문서양식관리
	 * 문서양식 저장
	 * @param docFormVO 문서양식 VO
	 * @param model
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value="/efd/config/DocFormRegist.do")
	public String insertDocForm(
			final MultipartHttpServletRequest multiRequest
			, @ModelAttribute DocFormVO docFormVO 
			, ModelMap model
			, HttpServletRequest request
			, BindingResult bindingResult
			) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		beanValidator.validate(docFormVO, bindingResult);
		if(bindingResult.hasErrors()){
			//공통코드  문서양식분류 조회
			ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
			voComCode = new ComDefaultCodeVO();
	    	voComCode.setCodeId("COM101");
	    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
	    	CmmnDetailCode code = new CmmnDetailCode();
	    	code.setCode("FORM100");
	    	code.setCodeNm("전표관리양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM99");
	    	code.setCodeNm("수신문서양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM98");
	    	code.setCodeNm("공고정보양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM97");
	    	code.setCodeNm("공문접수양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM96");
	    	code.setCodeNm("공문시행양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM95");
	    	code.setCodeNm("지원사업공고양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM94");
	    	code.setCodeNm("수요조사양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM93");
	    	code.setCodeNm("자금결재양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM92");
	    	code.setCodeNm("재직증명서양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM91");
	    	code.setCodeNm("경력증명서양식");
	    	listComCode.add(code);
	    	model.addAttribute("formTy", listComCode);
			
			model.addAttribute("docFormVO", docFormVO);
			return "egovframework/sppartners/efd/config/efdDocFormRegist";
		}
		
		// 첨부파일 관련 첨부파일ID 생성
		List<FileVO> _result = null;
		String _atchFileId = "";

		final Map<String, MultipartFile> files = multiRequest.getFileMap();

		if(!files.isEmpty()){
			_result = fileUtil.parseFileInf(files, "DOCFORM_", 0, "", "", "approval");
			_atchFileId = fileService.insertFileInfs(_result);  //파일이 생성되고나면 생성된 첨부파일 ID를 리턴한다.
		}

    	// 리턴받은 첨부파일ID를 셋팅한다..
		docFormVO.setAtchFileId(_atchFileId);					// 첨부파일 ID
		
		configService.insertDocForm(docFormVO);
		return "redirect:/efd/config/DocFormList.do";
	}
	
	/**
	 * 설정 - 문서양식관리
	 * 문서양식 수정 폼
	 * @param docFormVO 문서양식 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/config/DocFormModifyView.do")
	public String updateDocFormView(
			@ModelAttribute DocFormVO docFormVO 
			, ModelMap model
			) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		//공통코드  문서양식분류 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM101");
    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	CmmnDetailCode code = new CmmnDetailCode();
    	code.setCode("FORM100");
    	code.setCodeNm("전표관리양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM99");
    	code.setCodeNm("수신문서양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM98");
    	code.setCodeNm("공고정보양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM97");
    	code.setCodeNm("공문접수양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM96");
    	code.setCodeNm("공문시행양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM95");
    	code.setCodeNm("지원사업공고양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM94");
    	code.setCodeNm("수요조사양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM93");
    	code.setCodeNm("자금결재양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM92");
    	code.setCodeNm("재직증명서양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM91");
    	code.setCodeNm("경력증명서양식");
    	listComCode.add(code);
    	code = new CmmnDetailCode();
    	code.setCode("FORM101");
    	code.setCodeNm("위임장");
    	listComCode.add(code);
    	model.addAttribute("formTy", listComCode);
		
    	ComDefaultCodeVO voSanctnTy = new ComDefaultCodeVO();
    	voSanctnTy = new ComDefaultCodeVO();
    	voSanctnTy.setCodeId("COM104");
    	List<?> listSanctnTy = cmmUseService.selectCmmCodeDetail(voSanctnTy);
    	model.addAttribute("sanctnTy", listSanctnTy);
    	
    	ComDefaultCodeVO voRspofc = new ComDefaultCodeVO();
    	voRspofc = new ComDefaultCodeVO();
    	voRspofc.setCodeId("RSPOFC");
    	List<?> listSRspofc = cmmUseService.selectCmmCodeDetail(voRspofc);
    	model.addAttribute("rspofcId", listSRspofc);
    	
		DocFormVO vo = configService.selectDocForm(docFormVO);
		model.addAttribute("docFormVO", vo);
		
		List<?> paramList = configService.selectDocFormParamList(docFormVO);
		model.addAttribute("paramList", paramList);
		
		List<DocFormSanctnLnVO> sanctnLnList = configService.selectDocFormSanctnLnList(docFormVO);
		model.addAttribute("sanctnLnList", sanctnLnList);
		
		return "egovframework/sppartners/efd/config/efdDocFormModify";
	}
	
	/**
	 * 설정 - 문서양식관리
	 * 문서양식을 수정 한다.
	 * @param docFormVO 문서양식 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/config/DocFormModify.do")
	public String updateDocForm(
			final MultipartHttpServletRequest multiRequest
			, @ModelAttribute DocFormVO docFormVO 
			, ModelMap model
			, HttpServletRequest request
			, BindingResult bindingResult
			, @RequestParam Map<?, ?> commandMap
			) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		beanValidator.validate(docFormVO, bindingResult);
		if(bindingResult.hasErrors()){
			//공통코드  문서양식분류 조회
			ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
			voComCode = new ComDefaultCodeVO();
	    	voComCode.setCodeId("COM101");
	    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
	    	CmmnDetailCode code = new CmmnDetailCode();
	    	code.setCode("FORM100");
	    	code.setCodeNm("전표관리양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM99");
	    	code.setCodeNm("수신문서양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM98");
	    	code.setCodeNm("공고정보양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM97");
	    	code.setCodeNm("공문접수양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM96");
	    	code.setCodeNm("공문시행양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM95");
	    	code.setCodeNm("지원사업공고양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM94");
	    	code.setCodeNm("수요조사양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM93");
	    	code.setCodeNm("자금결재양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM92");
	    	code.setCodeNm("재직증명서양식");
	    	listComCode.add(code);
	    	code = new CmmnDetailCode();
	    	code.setCode("FORM91");
	    	code.setCodeNm("경력증명서양식");
	    	listComCode.add(code);
	    	model.addAttribute("formTy", listComCode);
			
			model.addAttribute("docFormVO", docFormVO);
			return "egovframework/sppartners/efd/config/efdDocFormRegist";
		}
		
		/* *****************************************************************
    	// 첨부파일 관련 ID 생성 start....
		****************************************************************** */
		String _atchFileId = docFormVO.getAtchFileId();

		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		
		if(!files.isEmpty()){
			String atchFileAt = commandMap.get("atchFileAt") == null ? "" : (String)commandMap.get("atchFileAt");
			if("N".equals(atchFileAt)){
				List<FileVO> _result = fileUtil.parseFileInf(files, "DOCFORM_", 0, _atchFileId, "", "approval");
				_atchFileId = fileService.insertFileInfs(_result);

				// 첨부파일 ID 셋팅
				docFormVO.setAtchFileId(_atchFileId);    	// 첨부파일 ID

			}else{
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(_atchFileId);
				int _cnt = fileService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "DOCFORM_", _cnt, _atchFileId, "", "approval");
				fileService.updateFileInfs(_result);
			}
		}
		
		configService.updateDocForm(docFormVO);
		
		return "redirect:/efd/config/DocFormList.do";
	}
	
	/**
	 * 설정 - 대결자관리
	 * 대결자 정보를 가져온다.
	 * @param adbUserVO
	 * @param adbTree
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/config/SanctnAgentView.do")
	public String selectSanctnAgent(
			@ModelAttribute("adbUser") AdbUserVO adbUserVO,
			@ModelAttribute("adbTree") AdbTree adbTree,
			@ModelAttribute SanctnAgent sanctnAgent,
			ModelMap model
			) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		sanctnAgent.setSelfId(user.getUniqId());
		
		model.addAttribute("loginVO", user);
		model.addAttribute("result", configService.selectSanctnAgent(sanctnAgent));
		model.addAttribute("treeList", adbTreeService.selectAdbTreeList(adbTree));
		
		return "egovframework/sppartners/efd/config/efdSanctnAgentView";
	}
	
	/**
	 * 설정 - 대결자관리
	 * 대결자를 지정한다.
	 * @param sanctnAgent
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/config/SanctnAgentRegist.do")
	public String insertSanctnAgent(
			@ModelAttribute SanctnAgent sanctnAgent ,Model model
			) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		sanctnAgent.setSelfId(user.getUniqId());
		
		configService.updateSanctnAgent(sanctnAgent);
		
		return "redirect:/efd/config/SanctnAgentView.do";
	}
}
