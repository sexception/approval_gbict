package egovframework.com.sppartners.rep.week.web;

import java.util.ArrayList;
import java.util.HashMap;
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

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DocForm;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.rep.week.service.WeeklyReportService;
import egovframework.com.sppartners.rep.week.service.WeeklyReportVO;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 주간업무보고 대한 controller 클래스를 정의한다.
 *
 * @author 임종호
 * @since 2018. 4. 4.
 * @version 1.0
 * @see <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2018. 4. 4.  임종호         최초 생성
 *
 * </pre>
 */
@Controller
public class WeeklyReportController {

	private static Logger LOGGER = LoggerFactory.getLogger(DocForm.class);

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "weeklyReportService")
	private WeeklyReportService weeklyReportService;

	@Resource(name="configService")
	private ConfigService configService;

	/** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	/**
	 * 주간업무보고 목록
	 * @param wrVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/rep/week/list.do")
	public String selectRepWeekList(@ModelAttribute("searchVO") WeeklyReportVO wrVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		wrVO.setLoginVO(user);

		// EgovPropertyService.mapMaterial
		wrVO.setPageSize(propertiesService.getInt("pageSize"));

		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(wrVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(wrVO.getPageUnit());
		paginationInfo.setPageSize(wrVO.getPageSize());

		wrVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		wrVO.setLastIndex(paginationInfo.getLastRecordIndex());
		wrVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = weeklyReportService.selectWeeklyReportTotCnt(wrVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);

		model.addAttribute("resultList", weeklyReportService.selectWeeklyReportList(wrVO));

		return "egovframework/sppartners/rep/week/repWeekList";
	}

	/**
	 * 주간업무보고 등록 & 수정
	 * @param wrVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/rep/week/registView.do")
	public String repWeekRegistView(@ModelAttribute WeeklyReportVO wrVO, Model model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		wrVO.setLoginVO(user);
		if( wrVO.getWrId() != null && !wrVO.getWrId().equals("") ) {
			System.out.println("$$$$$$$$$$$");
			model.addAttribute("wrVO", weeklyReportService.selectWeeklyReport(wrVO));
		} else {
			model.addAttribute("wrVO", wrVO);
		}

		return "egovframework/sppartners/rep/week/repWeekRegistView";
	}

	/**
	 * 주간업무보고 등록 처리
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/rep/week/regist.do")
	public String repWeekRegist(@ModelAttribute WeeklyReportVO wrVO, Model model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		wrVO.setWrWriterId(user.getUniqId());
		weeklyReportService.insertWeeklyReport(wrVO);
		return "redirect:/rep/week/list.do";
	}

	/**
	 * 주간업무보고 상세
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/rep/week/detail.do")
	public String repWeekDetail(@ModelAttribute WeeklyReportVO wrVO, Model model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		model.addAttribute("result", weeklyReportService.selectWeeklyReport(wrVO));
		return "egovframework/sppartners/rep/week/repWeekDetail";
	}

	/**
	 * 주간업무보고 머지
	 * @param wrVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/rep/week/merge.do")
	public String repWeekMerge(@RequestParam String[] arrWrId, Model model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		// 체크된 머지할 데이터
		Map<String, Object> param = new HashMap<>();
		param.put("arrWrId", arrWrId);
		model.addAttribute("result", weeklyReportService.selectWeeklyReportMergeList(param));

		// 주간업무보고 양식
		DocFormVO formVO = new DocFormVO();
		formVO.setFormSj("주간업무보고");
		model.addAttribute("docFormVO", configService.selectDocFormOne(formVO));

		return "egovframework/sppartners/rep/week/popRepWeekMerge";
	}

	/**
	 * 주간업무보고 삭제
	 * @param wrVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/rep/week/delete.do")
	public String repWeekDelete(@ModelAttribute WeeklyReportVO wrVO, Model model) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		weeklyReportService.deleteWeeklyReport(wrVO);
		return "redirect:/rep/week/list.do";
	}
}
