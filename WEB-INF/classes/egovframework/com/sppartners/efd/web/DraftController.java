package egovframework.com.sppartners.efd.web;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springmodules.validation.commons.DefaultBeanValidator;

import com.google.gson.Gson;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.efd.service.ApprovalService;
import egovframework.com.sppartners.efd.service.BtCnsul;
import egovframework.com.sppartners.efd.service.CnsulCnrs;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DocForm;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.DocumentService;
import egovframework.com.sppartners.efd.service.DraftingService;
import egovframework.com.sppartners.efd.service.DtCnsul;
import egovframework.com.sppartners.efd.service.HwpFileMngUtil;
import egovframework.com.sppartners.efd.service.OtoCnsul;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 전자결재 기안함에 대한 controller 클래스를 정의한다.
 *
 * @author 임종호
 * @since 2016. 7. 7.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 7.  임종호         최초 생성
 *
 * </pre>
 */
@Controller
public class DraftController {

	private static Logger LOGGER = LoggerFactory.getLogger(DocForm.class);

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name="draftingService")
	private DraftingService draftingService;

	@Resource(name="approvalService")
	private ApprovalService approvalService;

	@Resource(name="configService")
	private ConfigService configService;

	@Resource(name="documentService")
	private DocumentService documentService;

	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	// 첨부파일 관련
	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileService;

	@Resource(name="EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

	@Resource(name="HwpFileMngUtil")
	private HwpFileMngUtil hwpFileUtil;


	/** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	/**
	 * 기안함 - 기안문서
	 * 기안함 - 임시저장문서
	 * 완료함 - 기안문서
	 * 기안문서 목록 정보를 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/DraftingList.do")
	public String draftingList(
			@ModelAttribute(value="cnsulVO") CnsulVO cnsulVO
			, Model model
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
		cnsulVO.setApplcntId(user.getUniqId());

		// 품의정보 상태 작성코드 01 (임시저장)
		if( cnsulVO.getCnsulSttus() == null )
			cnsulVO.setCnsulSttus("01");

		// 검색시 필요한 문서양식 목록
		DocFormVO docFormListVO = new DocFormVO();
		docFormListVO.setUseAt("Y");
		docFormListVO.setPagingAt("N");
		List<?> docFormList = configService.selectDocFormList(docFormListVO);
		model.addAttribute("docFormList", docFormList);

		// EgovPropertyService.mapMaterial
		cnsulVO.setPageSize(propertiesService.getInt("pageSize"));

		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(cnsulVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(cnsulVO.getPageUnit());
		paginationInfo.setPageSize(cnsulVO.getPageSize());

		cnsulVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		cnsulVO.setLastIndex(paginationInfo.getLastRecordIndex());
		cnsulVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = draftingService.selectDraftingTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);

		model.addAttribute("draftList", draftingService.selectDraftingList(cnsulVO));

		if( cnsulVO.getCnsulSttus().equals("01") ) {
			return "egovframework/sppartners/efd/draft/efdTmpDraftingList";		// 기안함 - 임시저장문서
		} else if ( cnsulVO.getCnsulSttus().equals("02") || cnsulVO.getCnsulSttus().equals("05") || cnsulVO.getCnsulSttus().equals("06") ) {
			return "egovframework/sppartners/efd/draft/efdDraftingList";		// 기안함 - 기안문서
		} {
			return "egovframework/sppartners/efd/complete/efdDraftingList";		// 완료함 - 기안문서
		}

	}

	/**
	 * 기안함 - 기안문서
	 * 기안작성 전 문서양식과 부서를 선택한다.
	 * @param docFormVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/DraftingFormType.do")
	public String selectDocFormList(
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

		model.addAttribute("userVO", user);

		// 공통코드  문서양식분류 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM101");
    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	model.addAttribute("formTy", listComCode);

		docFormVO.setUseAt("Y");
		docFormVO.setPagingAt("N");
		List<?> docFormList = configService.selectDocFormList(docFormVO);

		model.addAttribute("docFormList", docFormList);
		return "egovframework/sppartners/efd/draft/efdDraftingFormType";
	}

	/**
	 * 기안함 - 기안문서
	 * 기안작성 등록 화면
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/DraftingRegistView.do")
	public String insertCnsulView(
			@ModelAttribute CnsulVO cnsulVO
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

		String returnPage = "egovframework/sppartners/efd/draft/efdDraftingRegist";


		model.addAttribute("userVO", user);

		if( cnsulVO.getApplcntId() == null ) {
			cnsulVO.setApplcntId(user.getUniqId());
		}

		// 공통코드  문서양식분류 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM101");
    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	model.addAttribute("formTy", listComCode);

    	// 문서양식 목록
		DocFormVO docFormListVO = new DocFormVO();
		docFormListVO.setUseAt("Y");
		docFormListVO.setPagingAt("N");
		List<?> docFormList = configService.selectDocFormList(docFormListVO);
		model.addAttribute("docFormList", docFormList);

		// 없을 시 첫번째 문서(내부결재기안문)
		if( cnsulVO.getDocFormId() == null ) {
			DocFormVO docFormVO = (DocFormVO)docFormList.get(0);
			docFormVO = configService.selectDocForm(docFormVO);
			cnsulVO.setDocFormId(docFormVO.getDocFormId());
			List<?> docFormParamVO = configService.selectDocFormParamList(docFormVO);
			model.addAttribute("docFormVO", docFormVO);
			model.addAttribute("docFormParamVO", docFormParamVO);
		}

		// 문서양식 선택
		if( cnsulVO.getDocFormId() != null && !cnsulVO.getDocFormId().equals("") ) {
			DocFormVO docFormVO = new DocFormVO();
			docFormVO.setDocFormId(cnsulVO.getDocFormId());
			docFormVO = configService.selectDocForm(docFormVO);
			List<?> docFormParamVO = configService.selectDocFormParamList(docFormVO);
			model.addAttribute("docFormVO", docFormVO);
			model.addAttribute("docFormParamVO", docFormParamVO);

			switch (docFormVO.getFormSj()) {
			case "국내출장품의서":
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/dtcnsul/efdDtCnsulRegist");
				break;
			case "해외출장품의서":
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/btcnsul/efdBtCnsulRegist");
				break;
			case "출장복명서":
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/btresult/efdBtResultRegist");
				break;
			case "초과근무명령서":
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/otocnsul/efdOtoCnsulRegist");
				break;
			case "초과근무내역서":
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/otscnsul/efdOtsCnsulRegist");
				break;
			case "검사조서":
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/ercnsul/efdErCnsulRegist");
				break;
			case "교육신청서":
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/educnsul/efdEduCnsulRegist");
				break;
			default:
				break;
			}
		}

		// 자동결재선
		model.addAttribute("autoSanctnId", draftingService.selectAutoSanctn(cnsulVO));
		return returnPage;
	}

	/**
	 * 기안함 - 기안문서
	 * 기안문서를 등록한다.
	 * @param multiRequest
	 * @param cnsulVO
	 * @param param
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/DraftingRegist.do")
	public String insertCnsul(
			final MultipartHttpServletRequest multiRequest
			, @ModelAttribute CnsulVO cnsulVO
			, @RequestParam Map<String, Object> param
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

		// 문서양식정보를 조회한다.
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setDocFormId(cnsulVO.getDocFormId());
		docFormVO = configService.selectDocForm(docFormVO);
		param.put("tableName", docFormVO.getTableName());	// sql생성을 위한 셋팅

		/* *****************************************************************
    	// 첨부파일 관련 ID 생성 start....
		****************************************************************** */
		String _atchFileId = "";
		if( cnsulVO.getAtchFileId() != null ) {
			_atchFileId = cnsulVO.getAtchFileId();
		}

		final Map<String, MultipartFile> files = multiRequest.getFileMap();

		if(!files.isEmpty()){
			String atchFileAt = param.get("atchFileAt") == null ? "" : (String)param.get("atchFileAt");
			if("N".equals(atchFileAt)){
				List<FileVO> _result = fileUtil.parseFileInf(files, "APPR_", 0, _atchFileId, "", "approval");
				_atchFileId = fileService.insertFileInfs(_result);

				// 첨부파일 ID 셋팅
				cnsulVO.setAtchFileId(_atchFileId);    	// 첨부파일 ID

			}else{
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(_atchFileId);
				int _cnt = fileService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "APPR_", _cnt, _atchFileId, "", "approval");
				fileService.updateFileInfs(_result);
			}
		}

		// 한글문서 정보 저장
		SanctnHist sanctnHist = cnsulVO.getSanctnHist();
		FileVO hwpFvo = null;
		String atchFileId = "";
		String fileName = "v1.0.hwp";
		String hwpData = (String) param.get("hwpData");

		hwpFvo = hwpFileUtil.parseHwpFileInf(hwpData, "HWP_", 0, "", "", fileName);
		atchFileId = fileService.insertFileInf(hwpFvo);

		LoginVO loginUser = draftingService.selectDraftDate(cnsulVO.getApplcntId()); //기안자 부서정보

		sanctnHist.setHwpFileId(atchFileId);	// 리턴받은 첨부파일ID를 셋팅한다.
		sanctnHist.setHwpFileSn(0);				// 최초 등록 시 순번 0
		cnsulVO.setSanctnHist(sanctnHist);
		cnsulVO.setApplcntdeptId(loginUser.getOrgnztId()); //신청자 부서 아이디
		cnsulVO.setApplcntdeptName(loginUser.getOrgnztNm()); //신청자 부서 이름

		draftingService.insertDrafting(cnsulVO, param);

		String reUrl = "";
		switch (docFormVO.getFormSj()) {
		case "수신문서":
			reUrl = "redirect:/efd/receive/WaitingList.do";
			break;
		case "공문접수":
			reUrl = "redirect:/efd/receive/OdRequestList.do";
			break;
		case "공문시행":
			reUrl = "redirect:/efd/receive/OdRequestList.do";
			break;
		case "재직증명서":
			reUrl = "redirect:/efd/receive/CertificateList.do";
			break;
		case "경력증명서":
			reUrl = "redirect:/efd/receive/CertificateList.do";
			break;
		default:
			reUrl = "redirect:/efd/draft/DraftingList.do?cnsulSttus=" + cnsulVO.getCnsulSttus();
			break;
		}
		return reUrl;
	}
	/**
	 * 기안함 - 기안문서
	 * 기안문서 상세 정보를 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/draft/DraftingView.do")
	public String proceedingView(
			@ModelAttribute CnsulVO cnsulVO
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

		model.addAttribute("userVO", user);

		// 품의정보
		CnsulVO cnResult = draftingService.selectDrafting(cnsulVO);

		// 결재이력 중 최신 하나의 정보와 결재이력 상세(휴가품의이력 등등) 정보
		Map<String, Object> hisResult = draftingService.selectSanctnHist(cnResult);

		// 문서양식변수정보 결재이력상세와 매칭시키기 위해
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setDocFormId(cnResult.getDocFormId());
		List<?> docFormParamVO = configService.selectDocFormParamList(docFormVO);

		model.addAttribute("result", cnResult);
		model.addAttribute("sanctnHist", hisResult);
		model.addAttribute("docFormParamVO", docFormParamVO);
		model.addAttribute("isApprovalCancel", draftingService.isApprovalCancel(cnsulVO));

		return "egovframework/sppartners/efd/draft/efdDraftingView";
	}

	/**
	 * 기안함 - 임시저장문서
	 * 임시저장문서 수정 폼
	 * @param cnsulVO 품의정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/draft/DraftingModifyView.do")
	public String insertTmpCnsulView(
			@ModelAttribute CnsulVO cnsulVO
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

		model.addAttribute("userVO", user);

		//공통코드  문서양식분류 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM101");
    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	model.addAttribute("formTy", listComCode);

    	// 문서양식 목록
		DocFormVO docFormListVO = new DocFormVO();
		docFormListVO.setUseAt("Y");
		docFormListVO.setPagingAt("N");
		List<?> docFormList = configService.selectDocFormList(docFormListVO);
		model.addAttribute("docFormList", docFormList);

		// 품의정보
		CnsulVO cnResult = draftingService.selectDrafting(cnsulVO);

		// 결재이력 중 최신 하나의 정보와 결재이력 상세(휴가품의이력 등등) 정보
		Map<String, Object> hisResult = draftingService.selectSanctnHist(cnResult);

		// 문서양식변수정보 결재이력상세와 매칭시키기 위해
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setDocFormId(cnResult.getDocFormId());
		List<?> docFormParamVO = configService.selectDocFormParamList(docFormVO);
		docFormVO = configService.selectDocForm(docFormVO);

		if ("전표관리양식".equals(docFormVO.getFormTyNm())) {
			model.addAttribute("approKey", draftingService.selectApproKey(cnsulVO));
		}

		model.addAttribute("cnsulVO", cnResult);
		model.addAttribute("sanctnHist", hisResult);
		model.addAttribute("docFormParamVO", docFormParamVO);

		CnsulVO tmpCnsul = new CnsulVO();
		if( cnResult.getRcverCnsulId() == null ) {
			tmpCnsul.setCnsulId(cnResult.getCnsulId());
			String formSj = draftingService.selectDocFormCnsulAndRecver(cnsulVO);
			switch (formSj) {
			case "국내출장품의서":
				model.addAttribute("dtCnsul", draftingService.selectDtCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/dtcnsul/efdDtCnsulTmp");
				break;
			case "해외출장품의서":
				model.addAttribute("btCnsul", draftingService.selectBtCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/btcnsul/efdBtCnsulTmp");
				break;
			case "출장복명서":
				model.addAttribute("btResult", draftingService.selectBtResult(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/btresult/efdBtResultTmp");
				break;
			case "초과근무명령서":
				model.addAttribute("otoCnsul", draftingService.selectOtoCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/otocnsul/efdOtoCnsulTmp");
				break;
			case "초과근무내역서":
				model.addAttribute("otsCnsul", draftingService.selectOtsCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/otscnsul/efdOtsCnsulTmp");
				break;
			case "검사조서":
				model.addAttribute("erCnsul", draftingService.selectErCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/ercnsul/efdErCnsulTmp");
				break;
			case "교육신청서":
				model.addAttribute("eduCnsul", draftingService.selectEduCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/educnsul/efdEduCnsulTmp");
				break;
			default:
				break;
			}
		} else {
			tmpCnsul.setCnsulId(cnResult.getRcverCnsulId());
			String formSj = draftingService.selectDocFormCnsulAndRecver(cnsulVO);
			switch (formSj) {
			case "국내출장품의서":
				model.addAttribute("dtCnsul", draftingService.selectDtCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/dtcnsul/efdDtCnsulModify");
				break;
			case "해외출장품의서":
				model.addAttribute("btCnsul", draftingService.selectBtCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/btcnsul/efdBtCnsulModify");
				break;
			case "출장복명서":
				model.addAttribute("btResult", draftingService.selectBtResult(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/btresult/efdBtResultModify");
				break;
			case "초과근무명령서":
				model.addAttribute("otoCnsul", draftingService.selectOtoCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/otocnsul/efdOtoCnsulModify");
				break;
			case "초과근무내역서":
				model.addAttribute("otsCnsul", draftingService.selectOtsCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/otscnsul/efdOtsCnsulModify");
				break;
			case "검사조서":
				model.addAttribute("erCnsul", draftingService.selectErCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/ercnsul/efdErCnsulModify");
				break;
			case "교육신청서":
				model.addAttribute("eduCnsul", draftingService.selectEduCnsul(tmpCnsul));
				model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/educnsul/efdEduCnsulModify");
				break;
			default:
				break;
			}
		}

		return "egovframework/sppartners/efd/draft/efdDraftingModify";
	}

	/**
	 * 기안함 - 임시저장문서
	 * 기안문서를 수정한다.(임시저장문서 수정)
	 * 품의정보, 결재이력, 이력상세 수정
	 * @param cnsulVO 품의정보 VO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/DraftingModify.do")
	public String updateCnsul(
			final MultipartHttpServletRequest multiRequest
			, @ModelAttribute CnsulVO cnsulVO
			, @RequestParam Map<String, Object> param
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

		// 문서양식정보를 조회한다.
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setDocFormId(cnsulVO.getDocFormId());
		docFormVO = configService.selectDocForm(docFormVO);
		param.put("tableName", docFormVO.getTableName());	// sql생성을 위한 셋팅

		/* *****************************************************************
    	// 첨부파일 관련 ID 생성 start....
		****************************************************************** */
		String _atchFileId = cnsulVO.getAtchFileId();

		final Map<String, MultipartFile> files = multiRequest.getFileMap();

		if(!files.isEmpty()){
			String atchFileAt = param.get("atchFileAt") == null ? "" : (String)param.get("atchFileAt");
			if("N".equals(atchFileAt)){
				List<FileVO> _result = fileUtil.parseFileInf(files, "APPR_", 0, _atchFileId, "", "approval");
				_atchFileId = fileService.insertFileInfs(_result);

				// 첨부파일 ID 셋팅
				cnsulVO.setAtchFileId(_atchFileId);    	// 첨부파일 ID

			}else{
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(_atchFileId);
				int _cnt = fileService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "APPR_", _cnt, _atchFileId, "", "approval");
				fileService.updateFileInfs(_result);
			}
		}

		// 한글문서 정보 저장
		SanctnHist sanctnHist = cnsulVO.getSanctnHist();
		String atchFileId = sanctnHist.getHwpFileId();
		FileVO hwpFvo = new FileVO();
		hwpFvo.setAtchFileId(atchFileId);

		String fileName = "";
		fileName += "v1.0.hwp";

		String hwpData = (String) param.get("hwpData");
		int hwpCnt = fileService.getMaxFileSN(hwpFvo);
		hwpFvo = hwpFileUtil.parseHwpFileInf(hwpData, "HWP_", hwpCnt, atchFileId, "", fileName);

		List<FileVO> hwpFvoList = new ArrayList<FileVO>();
		hwpFvoList.add(hwpFvo);
		fileService.updateFileInfs(hwpFvoList);

		LoginVO draftingUser = draftingService.selectDraftCnsul(cnsulVO.getCnsulId()); //기안자 문서 조회

		sanctnHist.setHwpFileId(atchFileId);	// 리턴받은 첨부파일ID를 셋팅한다.
		sanctnHist.setHwpFileSn(hwpCnt);			// 최초 등록 시 순번 0
		cnsulVO.setSanctnHist(sanctnHist);
		cnsulVO.setApplcntdeptId(draftingUser.getOrgnztId()); //신청자 부서 아이디
		cnsulVO.setApplcntdeptName(draftingUser.getOrgnztNm()); //신청자 부서 이름

		draftingService.updateDrafting(cnsulVO, param);

		return "redirect:/efd/draft/DraftingList.do?cnsulSttus=" + cnsulVO.getCnsulSttus();
	}

	/**
	 * 기안함 - 기안문서
	 * 상신한 기안문을 취소한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/DraftingCancel.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String updateDraftingCancel(
			@ModelAttribute CnsulVO cnsulVO, Model model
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

		if( cnsulVO.getDocFormId() != null ) {
			DocFormVO docFormVO = new DocFormVO();
			docFormVO.setDocFormId(cnsulVO.getDocFormId());
			docFormVO = configService.selectDocForm(docFormVO);

			cnsulVO.setDocFormVO(docFormVO);
		}
		draftingService.updateDraftingCancel(cnsulVO);

		return "success";
		//return "redirect:/efd/draft/DraftingList.do?cnsulSttus=" + cnsulVO.getCnsulSttus();
	}

	/**
	 * 한글 문서를 불러온다.
	 * @param fileVO 첨부파일 VO
	 * @return String base64 encoding 된 문자열
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/HwpFileLoad.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String HwpFileLoad(
			@ModelAttribute FileVO fileVO , Model model
			) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		FileVO fvo = new FileVO();
		fvo = draftingService.selectFileInf(fileVO);

		String result =  hwpFileUtil.readUploadedFile(fvo);
		return result;
	}

	/**
	 * 결재자선 정보를 조회한다.
	 * @param sanctnVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/SelectSanctnerLnList.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String selectSanctnerLnList(
			@ModelAttribute SanctnVO sanctnVO
			) throws Exception {

		List<?> list = draftingService.selectSanctnerLnList(sanctnVO);

		Gson gson = new Gson();
		return gson.toJson(list);
	}

	/**
	 * 결재 정보와 결재자선 정보를 저장한다.
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/SanctnRegist.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String insertSanctn(
			@ModelAttribute SanctnVO sanctnVO
			) throws Exception {

		// 사용자 로그인 정보
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		sanctnVO.setRegisterId(user.getUniqId());

		String sanctnId = draftingService.insertSanctn(sanctnVO);

		Gson gson = new Gson();
		return gson.toJson(sanctnId);
	}

	/**
	 * 결재자선 정보를 삭제한다.
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/SanctnDelete.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String deleteSanctnerLnList(
			@ModelAttribute SanctnVO sanctnVO
			) throws Exception {

		draftingService.updateSanctn(sanctnVO);

		return "success";
	}

	/**
	 * 전자결재 왼쪽 메뉴 bedge
	 * 왼쪽 메뉴 badge 표시 정보 조회
	 * @param fileVO 첨부파일 VO
	 * @return String base64 encoding 된 문자열
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/LeftMenuBedge.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String selectLeftMenuBedge() throws Exception {

		// 사용자 로그인 정보
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();

		String tmpAuthor = "";
		if( user.getAuthor() != null ) {
			if( user.getAuthor().indexOf("A") > -1 ) {
				tmpAuthor = "A";
			}
		}
		user.setTmpAuthor(tmpAuthor);

		Map<String, Object> result = draftingService.selectMenuTotCnt(user);

		Gson gson = new Gson();

		return gson.toJson(result);
	}

	/**
	 * 품의공유정보를 등록 수정한다.
	 * @param cnsulVO
	 * @return
	 */
	@RequestMapping(value="/efd/CnsulCnrsRegist.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String updateCnsulCnrs(
			@ModelAttribute CnsulVO cnsulVO
			) throws Exception {

		for( CnsulCnrs cnsulCnrs : cnsulVO.getCnsulCnrsList() ) {
			cnsulCnrs.setCnsulId(cnsulVO.getCnsulId());
			draftingService.updateCnsulCnrs(cnsulCnrs);
		}
		return "success";
	}

	/**
	 * 기안문서를 이관한다.
	 * transusrId : 이관인ID 이관해준 사용자의 ID(기존 applcntId를 가진 사용자)
	 * applcntId : 이관받은 사용자의 ID
	 * transDt : 이관일자
	 * @param cnsulVO
	 * @return
	 */
	@RequestMapping(value="/efd/TransUser.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String updateTransUser(
			@ModelAttribute CnsulVO cnsulVO
			) throws Exception {
		draftingService.updateCnsul(cnsulVO);
		return "success";
	}

	/**
	 * 신규 문서번호를 생성한다.
	 * 결재가 완료된 기안문서에 대해서
	 * @param cnsulVO cnsulId
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/CreateDocNo.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String selectCnsulDocNo(
			@ModelAttribute CnsulVO cnsulVO
			) throws Exception {
		Gson gson = new Gson();

		CnsulVO result = draftingService.selectCnsulDocNo(cnsulVO);
		if( result.getDocNo() == null || result.getDocNo().equals("") ) {
			return gson.toJson("");
		} else {
			return gson.toJson(result);
		}
	}

	/**
	 * 신규 문서번호를 생성한다.
	 * 결재가 완료된 기안문서에 대해서
	 * @param cnsulVO cnsulId
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/CreateDocNoNaming.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String selectCnsulDocNoNaming(
			@ModelAttribute CnsulVO cnsulVO
			) throws Exception {
		Gson gson = new Gson();
		return gson.toJson(draftingService.selectCnsulDocNoNaming(cnsulVO));
	}

	/**
	 * 기안함 - 임시저장문서
	 * 임시저장문서를 삭제한다.
	 * @param cnsulVO cnsulId
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/DeleteCnsul.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String deleteCnsul(@ModelAttribute CnsulVO cnsulVO) throws Exception {
		if (cnsulVO.getDocFormId() != null ) {
			DocFormVO docFormVO = new DocFormVO();
			docFormVO.setDocFormId(cnsulVO.getDocFormId());
			docFormVO = configService.selectDocForm(docFormVO);

			cnsulVO.setDocFormVO(docFormVO);
		}

		draftingService.deleteCnsul(cnsulVO);
		return "success";
	}

	/**
	 * 기안함 - 기안문서
	 * 특정한 양식으로 기안문서를 작성한다.(공고정보양식, 공문접수신청)
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/DraftingTargetRegistView.do")
	public String insertTargetCnsulView(
			@RequestParam Map<String, Object> dataParam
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

		model.addAttribute("userVO", user);

		// 공통코드  문서양식분류 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM101");
    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	model.addAttribute("formTy", listComCode);

    	// 문서양식 목록
		DocFormVO docFormListVO = new DocFormVO();
		docFormListVO.setUseAt("Y");
		docFormListVO.setPagingAt("N");
		List<?> docFormList = configService.selectDocFormList(docFormListVO);
		model.addAttribute("docFormList", docFormList);

		// 넘겨받은양식
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setFormTyNm((String)dataParam.get("formTyNm"));

		docFormVO = configService.selectDocFormOne(docFormVO);
		List<?> docFormParamVO = configService.selectDocFormParamList(docFormVO);

		model.addAttribute("docFormVO", docFormVO);
		model.addAttribute("docFormParamVO", docFormParamVO);

		if ("전표관리양식".equals(dataParam.get("formTyNm"))) {
			model.addAttribute("resultFundDetail", draftingService.selectDraftingTargetFundDetail(dataParam));
			model.addAttribute("approKey", (String) dataParam.get("approKey"));
		} else {
			model.addAttribute("resultData", draftingService.selectDraftingTargetData(dataParam));
		}

		// 자동결재선
		CnsulVO cnsulVO = new CnsulVO();
		cnsulVO.setApplcntId(user.getUniqId());
		cnsulVO.setDocFormId(docFormVO.getDocFormId());
		model.addAttribute("autoSanctnId", draftingService.selectAutoSanctn(cnsulVO));

		return "egovframework/sppartners/efd/draft/efdDraftingTargetRegist";
	}

	/**
	 * 근거문서로 가져온 데이터 들을 조회한다.
	 * 왼쪽 메뉴 badge 표시 정보 조회
	 * @param fileVO 첨부파일 VO
	 * @return String base64 encoding 된 문자열
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/SelectBasisDocAndPreList.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String selectLeftMenuBedge(
			@ModelAttribute CnsulVO cnsulVO,Model model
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

		cnsulVO.setApplcntId(user.getUniqId());
		cnsulVO.setCnsulSttus("04");

		List<CnsulVO> result = documentService.selectBasisDocAndPreList(cnsulVO);

		Gson gson = new Gson();

		return gson.toJson(result);
	}

	/**
	 * 메인화면의 진행중 결재할 문서 반려문서 카운팅
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/MainApprovalCnt.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String MainApprovalCnt(
			@ModelAttribute(value="cnsulVO") CnsulVO cnsulVO
			, Model model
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

		cnsulVO.setApplcntId(user.getUniqId());
		cnsulVO.setLoginVO(user);

		Integer totCnt = 0;
		switch (cnsulVO.getCmd()) {
		case "01":
			cnsulVO.setCnsulSttus("02");
			totCnt = draftingService.selectMainApprovalCnt(cnsulVO);
			break;
		case "02":
			totCnt = approvalService.selectWaitingTotCnt(cnsulVO);
			break;
		case "03":
			cnsulVO.setCnsulSttus("03");
			totCnt = draftingService.selectMainApprovalCnt(cnsulVO);
			break;
		default:
			break;
		}

		Gson gson = new Gson();

		return gson.toJson(totCnt);
	}

	/**
	 * 메인화면의 진행중 결재할 문서 반려문서 카운팅
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/MainApprovalList.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String MainApprovalList(
			@ModelAttribute(value="cnsulVO") CnsulVO cnsulVO
			, Model model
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

		cnsulVO.setApplcntId(user.getUniqId());

		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(cnsulVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(cnsulVO.getPageUnit());
		paginationInfo.setPageSize(cnsulVO.getPageSize());

		cnsulVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		cnsulVO.setLastIndex(paginationInfo.getLastRecordIndex());
		cnsulVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		List<CnsulVO> result = draftingService.selectMainApprovalList(cnsulVO);

		Gson gson = new Gson();

		return gson.toJson(result);
	}

	/**
	 * 출장복명서에 필요한 출장품의서 목록 정보를 가져온다.(JSON)
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/SelectDtCnsulListToJson.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String SelectDtCnsulListToJson(
			@ModelAttribute(value="cnsulVO") CnsulVO cnsulVO
			, Model model
			) throws Exception {

		// 사용자 로그인 정보
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		cnsulVO.setApplcntId(user.getUniqId());

		List<CnsulVO> result = draftingService.selectDtCnsulList(cnsulVO);

		Gson gson = new Gson();

		return gson.toJson(result);
	}

	/**
	 * 출장복명서에 필요한 국내출장품의서 정보를 가져온다.(JSON)
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/SelectDtCnsulToJson.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String SelectDtCnsulToJson(
			@ModelAttribute(value="cnsulVO") CnsulVO cnsulVO
			, Model model
			) throws Exception {

		// 사용자 로그인 정보
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		cnsulVO.setApplcntId(user.getUniqId());

		DtCnsul result = draftingService.selectDtCnsul(cnsulVO);

		Gson gson = new Gson();

		return gson.toJson(result);
	}

	/**
	 * 출장복명서에 필요한 해외출장품의서 정보를 가져온다.(JSON)
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/SelectBtCnsulToJson.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String SelectBtCnsulToJson(
			@ModelAttribute(value="cnsulVO") CnsulVO cnsulVO
			, Model model
			) throws Exception {

		// 사용자 로그인 정보
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		cnsulVO.setApplcntId(user.getUniqId());

		BtCnsul result = draftingService.selectBtCnsul(cnsulVO);

		Gson gson = new Gson();

		return gson.toJson(result);
	}

	/**
	 * 초과근무내역서에 필요한 초과근무명령서 목록 정보를 가져온다.(JSON)
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/SelectOtoCnsulListToJson.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String SelectOtoCnsulListToJson(
			@ModelAttribute(value="cnsulVO") CnsulVO cnsulVO
			, Model model
			) throws Exception {

		// 사용자 로그인 정보
		//LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		//cnsulVO.setApplcntId(user.getUniqId());

		List<CnsulVO> result = draftingService.selectOtoCnsulList(cnsulVO);

		Gson gson = new Gson();

		return gson.toJson(result);
	}

	/**
	 * 초과근무내역서에 필요한 초과근무명령서 정보를 가져온다.(JSON)
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/SelectOtoCnsulToJson.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String SelectOtoCnsulToJson(
			@ModelAttribute(value="cnsulVO") CnsulVO cnsulVO
			, Model model
			) throws Exception {

		// 사용자 로그인 정보
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		cnsulVO.setApplcntId(user.getUniqId());

		OtoCnsul result = draftingService.selectOtoCnsul(cnsulVO);

		Gson gson = new Gson();

		return gson.toJson(result);
	}

	/**
	 * 한글 문서를 불러온다.(인쇄용)
	 * @param fileVO 첨부파일 VO
	 * @return String base64 encoding 된 문자열
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/HwpFileLoadWithCnsul.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String HwpFileLoadWithCnsul(
			@ModelAttribute CnsulVO cnsulVO , Model model
			) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		FileVO fvo = new FileVO();
		fvo = draftingService.selectFileInfWithCnsul(cnsulVO);

		String result =  hwpFileUtil.readUploadedFile(fvo);
		return result;
	}

	/**
	 * 첨부파일 수정 정리
	 * @param cnsulVO 품의정보 VO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/draft/DraftingFileModify.do")
	public String updateCnsulFile(
			final MultipartHttpServletRequest multiRequest
			, @ModelAttribute CnsulVO cnsulVO
			, @RequestParam Map<String, Object> param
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

		/* *****************************************************************
    	// 첨부파일 관련 ID 생성 start....
		****************************************************************** */
		String _atchFileId = cnsulVO.getAtchFileId();

		final Map<String, MultipartFile> files = multiRequest.getFileMap();

		if(!files.isEmpty()){
			String atchFileAt = param.get("atchFileAt") == null ? "" : (String)param.get("atchFileAt");
			if("N".equals(atchFileAt)){
				List<FileVO> _result = fileUtil.parseFileInf(files, "APPR_", 0, _atchFileId, "", "approval");
				_atchFileId = fileService.insertFileInfs(_result);

				// 첨부파일 ID 셋팅
				cnsulVO.setAtchFileId(_atchFileId);    	// 첨부파일 ID

			}else{
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(_atchFileId);
				int _cnt = fileService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "APPR_", _cnt, _atchFileId, "", "approval");
				fileService.updateFileInfs(_result);
			}
		}

		draftingService.updateDraftingFile(cnsulVO);

		return "redirect:/efd/document/DocumentMasterView.do?cnsulId=" + cnsulVO.getCnsulId();
	}
}
