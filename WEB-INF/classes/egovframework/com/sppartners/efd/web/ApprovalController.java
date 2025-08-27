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
import egovframework.com.cmm.annotation.IncludedInfo;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.dam.map.mat.service.MapMaterialVO;
import egovframework.com.dam.per.service.KnoPersonalVO;
import egovframework.com.sppartners.efd.service.ApprovalService;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DocForm;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.DraftingService;
import egovframework.com.sppartners.efd.service.HwpFileMngUtil;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 전자결재 결재함에 대한 controller 클래스를 정의한다.
 *
 * @author 임종호
 * @since 2016. 9. 2.
 * @version 1.0
 * @see <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 2.  임종호         최초 생성
 *
 * </pre>
 */
@Controller
public class ApprovalController {

	private static Logger LOGGER = LoggerFactory.getLogger(DocForm.class);

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "draftingService")
	private DraftingService draftingService;

	@Resource(name = "approvalService")
	private ApprovalService approvalService;

	@Resource(name = "configService")
	private ConfigService configService;

	@Resource(name = "EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	// 첨부파일 관련
	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

	@Resource(name = "HwpFileMngUtil")
	private HwpFileMngUtil hwpFileUtil;

	/** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	/**
	 * 결재함 - 결재대기문서 결재대기문서 목록을 조회한다.
	 *
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/efd/approval/WaitingList.do")
	public String selectApprovalList(@ModelAttribute CnsulVO cnsulVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		cnsulVO.setLoginVO(user);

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

		int totCnt = approvalService.selectWaitingTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);

		model.addAttribute("waitingList", approvalService.selectWaitingList(cnsulVO));

		return "egovframework/sppartners/efd/approval/efdWaitingList";
	}

	@ResponseBody
	@RequestMapping(value = "/efd/approval/WaitingListJson.do", produces = "application/json; charset=utf8")
	public String selectWaitingListJson(@ModelAttribute CnsulVO cnsulVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		cnsulVO.setLoginVO(user);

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

		int totCnt = approvalService.selectWaitingTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);

		List<?> waitingList = approvalService.selectWaitingList(cnsulVO);
		model.addAttribute("waitingList", waitingList);

		return new Gson().toJson(waitingList);
	}

	/**
	 * 결재함 - 결재대기문서 결재를 위한 기안문을 불러온다.
	 *
	 * @param cnsulVO
	 *            품의정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/efd/approval/WaitingView.do")
	public String approvalView(@ModelAttribute CnsulVO cnsulVO, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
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
		docFormVO = configService.selectDocForm(docFormVO);

		if ("전표관리양식".equals(docFormVO.getFormTyNm())) {
			model.addAttribute("approKey", draftingService.selectApproKey(cnsulVO));
		}

		model.addAttribute("result", cnResult);
		model.addAttribute("sanctnHist", hisResult);
		model.addAttribute("docFormParamVO", docFormParamVO);

		CnsulVO tmpCnsul = new CnsulVO();
		if (cnResult.getRcverCnsulId() == null) {
			tmpCnsul.setCnsulId(cnResult.getCnsulId());
		} else {
			tmpCnsul.setCnsulId(cnResult.getRcverCnsulId());
		}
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

		return "egovframework/sppartners/efd/approval/efdWaitingView";
	}

	/**
	 * 결재함 - 결재대기문서 기안문서를 결재, 반려한다. 품의정보, 결재이력, 이력상세 수정
	 *
	 * @param cnsulVO
	 *            품의정보 VO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/efd/approval/ApprovalRegist.do")
	public String approvalCnsul(final MultipartHttpServletRequest multiRequest, @ModelAttribute CnsulVO cnsulVO, @RequestParam Map<String, Object> param, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		// 문서양식정보를 조회한다.
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setDocFormId(cnsulVO.getDocFormId());
		docFormVO = configService.selectDocForm(docFormVO);
		param.put("tableName", docFormVO.getTableName()); // sql생성을 위한 셋팅

		/* *****************************************************************
		 * // 첨부파일 관련 ID 생성 start....
		 * *****************************************************************
		 */
		String _atchFileId = cnsulVO.getAtchFileId();

		final Map<String, MultipartFile> files = multiRequest.getFileMap();

		if (!files.isEmpty()) {
			String atchFileAt = param.get("atchFileAt") == null ? "" : (String) param.get("atchFileAt");
			if ("N".equals(atchFileAt)) {
				List<FileVO> _result = fileUtil.parseFileInf(files, "APPR_", 0, _atchFileId, "", "approval");
				_atchFileId = fileService.insertFileInfs(_result);

				// 첨부파일 ID 셋팅
				cnsulVO.setAtchFileId(_atchFileId); // 첨부파일 ID

			} else {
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

		String fileName = (String) param.get("hwpFileName");

		String hwpData = (String) param.get("hwpData");
		int hwpCnt = fileService.getMaxFileSN(hwpFvo);
		hwpFvo = hwpFileUtil.parseHwpFileInf(hwpData, "HWP_", hwpCnt, atchFileId, "", fileName);

		List<FileVO> hwpFvoList = new ArrayList<FileVO>();
		hwpFvoList.add(hwpFvo);
		fileService.updateFileInfs(hwpFvoList);

		LoginVO draftingUser = draftingService.selectDraftCnsul(cnsulVO.getCnsulId()); //기안자 문서 조회

		sanctnHist.setHwpFileId(atchFileId); // 리턴받은 첨부파일ID를 셋팅한다.
		sanctnHist.setHwpFileSn(hwpCnt); // 최초 등록 시 순번 0
		cnsulVO.setSanctnHist(sanctnHist);
		cnsulVO.setApplcntdeptId(draftingUser.getOrgnztId()); //신청자 부서 아이디
		cnsulVO.setApplcntdeptName(draftingUser.getOrgnztNm()); //신청자 부서 이름

		draftingService.updateDrafting(cnsulVO, param);

		return "redirect:/efd/approval/WaitingList.do";
	}

	/**
	 * 결재함 - 진행문서 완료함 - 결재문서 진행문서 목록을 조회한다.
	 *
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/efd/approval/ProceedingList.do")
	public String selectProceedingList(@ModelAttribute CnsulVO cnsulVO, Model model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		cnsulVO.setApplcntId(user.getUniqId());

		if (cnsulVO.getCnsulSttus() == null)
			cnsulVO.setCnsulSttus("02");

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

		int totCnt = approvalService.selectProceedingTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);

		model.addAttribute("cnsulList", approvalService.selectProceedingList(cnsulVO));

		if (cnsulVO.getCnsulSttus().equals("02")) {
			return "egovframework/sppartners/efd/approval/efdProceedingList";
		} else {
			return "egovframework/sppartners/efd/complete/efdApprovalList";
		}
	}

	/**
	 * 결재함 - 진행문서 진행중인 기안문을 불러온다.
	 *
	 * @param cnsulVO
	 *            품의정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/efd/approval/ProceedingView.do")
	public String proceedingView(@ModelAttribute(value = "cnsulVO") CnsulVO cnsulVO, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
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

		return "egovframework/sppartners/efd/approval/efdProceedingView";
	}
}
