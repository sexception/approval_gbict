package egovframework.com.cop.smt.djm.service.impl;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.mail.MailSender;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cop.smt.djm.service.ChargerVO;
import egovframework.com.cop.smt.djm.service.DeptJob;
import egovframework.com.cop.smt.djm.service.DeptJobBkmk;
import egovframework.com.cop.smt.djm.service.DeptJobBx;
import egovframework.com.cop.smt.djm.service.DeptJobBxVO;
import egovframework.com.cop.smt.djm.service.DeptJobCharger;
import egovframework.com.cop.smt.djm.service.DeptJobVO;
import egovframework.com.cop.smt.djm.service.DeptVO;
import egovframework.com.cop.smt.djm.service.EgovDeptJobService;
import egovframework.com.sppartners.adb.dao.AdbUserDAO;
import egovframework.com.sppartners.adb.service.AdbUserService;
import egovframework.com.sppartners.adb.vo.AdbCts;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * 개요
 * - 부서업무에 대한 ServiceImpl 클래스를 정의한다.
 *
 * 상세내용
 * - 부서업무에 대한 등록, 수정, 삭제, 조회기능을 제공한다.
 * - 부서업무의 조회기능은 목록조회, 상세조회로 구분된다.
 * @author 장철호
 * @version 1.0
 * @created 28-6-2010 오전 10:59:05
 *  <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2010.6.28	장철호          최초 생성
 *
 * </pre>
 */
@Service("EgovDeptJobService")
public class EgovDeptJobServiceImpl extends EgovAbstractServiceImpl implements EgovDeptJobService {

	@Resource(name = "DeptJobDAO")
    private DeptJobDAO deptJobDAO;

	@Resource(name="egovDeptJobIdGnrService")
	private EgovIdGnrService idgenServiceDeptJob;

	@Resource(name="egovDeptJobBxIdGnrService")
	private EgovIdGnrService idgenServiceDeptJobBx;

	@Resource(name="egovDeptJobChargerIdGnrService")
	private EgovIdGnrService idGnrServiceDeptJobCharger;

	@Resource(name = "adbUserDAO")
	private AdbUserDAO adbUserDAO;

	@Resource(name="EMSMailSender")
	private MailSender emsMailSender;

	@Resource(name = "adbUserService")
	private AdbUserService adbUserService;

	/**
	 * 담당자 목록을 조회한다.
	 * @param ChargerVO
	 * @return  Map<String, Object>
	 *
	 * @param chargerVO
	 */
	public Map<String, Object> selectChargerList(ChargerVO chargerVO) throws Exception{
		List<ChargerVO> result = deptJobDAO.selectChargerList(chargerVO);
		int cnt = deptJobDAO.selectChargerListCnt(chargerVO);

		Map<String, Object> map = new HashMap<String, Object>();

		map.put("resultList", result);
		map.put("resultCnt", Integer.toString(cnt));

		return map;
	}


	/**
	 * 부서 목록을 조회한다.
	 * @param DeptVO
	 * @return  List
	 *
	 * @param deptVO
	 */
	public Map<String, Object> selectDeptList(DeptVO deptVO) throws Exception{
		List<DeptVO> result = deptJobDAO.selectDeptList(deptVO);
		int cnt = deptJobDAO.selectDeptListCnt(deptVO);

		Map<String, Object> map = new HashMap<String, Object>();

		map.put("resultList", result);
		map.put("resultCnt", Integer.toString(cnt));

		return map;
	}

	/**
	 * 부서 정보를 조회한다.
	 * @param String
	 * @return  String
	 *
	 * @param String
	 */
	public String selectDept(String deptVO) throws Exception{
		return deptJobDAO.selectDept(deptVO);
	}

	/**
	 * 부서업무함 목록 전체를 조회한다.
	 * @param DeptJobBxVO
	 * @return  List
	 *
	 * @param deptJobBxVO
	 */
	public List<DeptJobBxVO> selectDeptJobBxListAll() throws Exception{
		return deptJobDAO.selectDeptJobBxListAll();
	}

	/**
	 * 부서업무함 목록을 조회한다.
	 * @param DeptJobBxVO
	 * @return  List
	 *
	 * @param deptJobBxVO
	 */
	public Map<String, Object> selectDeptJobBxList(DeptJobBxVO deptJobBxVO) throws Exception{
		List<DeptJobBxVO> result = deptJobDAO.selectDeptJobBxList(deptJobBxVO);
		int cnt = deptJobDAO.selectDeptJobBxListCnt(deptJobBxVO);

		Map<String, Object> map = new HashMap<String, Object>();

		map.put("resultList", result);
		map.put("resultCnt", Integer.toString(cnt));

		return map;
	}

	/**
	 * 부서업무함을 조회한다.
	 * @param DeptJobBxVO
	 * @return  DeptJobBxVO
	 *
	 * @param deptJobBxVO
	 */
	public DeptJobBxVO selectDeptJobBx(DeptJobBxVO deptJobBxVO) throws Exception{
		return deptJobDAO.selectDeptJobBx(deptJobBxVO);
	}

	/**
	 * 부서업무함 정보를 수정한다.
	 * @param DeptJobBxVO
	 * @return
	 *
	 * @param deptJobBxVO
	 */
	public void updateDeptJobBx(DeptJobBxVO deptJobBxVO) throws Exception{
		if(deptJobDAO.selectDeptJobBxOrdr(deptJobBxVO) > 0){
			deptJobDAO.updateDeptJobBxOrdrAll(deptJobBxVO);
		}
		deptJobDAO.updateDeptJobBx(deptJobBxVO);
	}

	/**
	 * 부서업무함 정보의 표시순서를 수정한다.
	 * @param DeptJobBx
	 * @return boolean
	 *
	 * @param deptJobBx
	 */
	public boolean updateDeptJobBxOrdr(DeptJobBxVO deptJobBxVO) throws Exception{

		boolean changed = false;
		if(deptJobBxVO.getOrdrCnd().equals("up")){
			deptJobBxVO.setIndictOrdr(deptJobBxVO.getIndictOrdr() - 1);
			if(deptJobDAO.selectDeptJobBxOrdr(deptJobBxVO) > 0){
				deptJobDAO.updateDeptJobBxOrdrUp(deptJobBxVO);
				deptJobDAO.updateDeptJobBxOrdr(deptJobBxVO);

				changed = true;
			}
		}else if(deptJobBxVO.getOrdrCnd().equals("down")){
			deptJobBxVO.setIndictOrdr(deptJobBxVO.getIndictOrdr() + 1);
			if(deptJobDAO.selectDeptJobBxOrdr(deptJobBxVO) > 0){
				deptJobDAO.updateDeptJobBxOrdrDown(deptJobBxVO);
				deptJobDAO.updateDeptJobBxOrdr(deptJobBxVO);

				changed = true;
			}
		}

		return changed;
	}

	/**
	 * 등록시 부서업무함의 순서를 조회한다.
	 * @param String
	 * @return  int
	 *
	 * @param deptId
	 */
	public int selectDeptJobBxOrdr(String deptId) throws Exception{
		return deptJobDAO.selectMaxDeptJobBxOrdr(deptId);
	}

	/**
	 * 부서업무함 정보를 등록한다.
	 * @param DeptJobBxVO
	 * @return
	 *
	 * @param deptJobBxVO
	 */
	public void insertDeptJobBx(DeptJobBxVO deptJobBxVO) throws Exception{
		deptJobBxVO.setDeptJobBxId(idgenServiceDeptJobBx.getNextStringId());
		if(deptJobDAO.selectDeptJobBxOrdr(deptJobBxVO) > 0){
			deptJobDAO.updateDeptJobBxOrdrAll(deptJobBxVO);
		}
		deptJobDAO.insertDeptJobBx(deptJobBxVO);
	}

	/**
	 * 부서내 부서업무함명의 건수를 조회한다.
	 * @param DeptJobBx
	 * @return int
	 *
	 * @param deptJobBx
	 */
	public int selectDeptJobBxCheck(DeptJobBx deptJobBx) throws Exception{
		return deptJobDAO.selectDeptJobBxCheck(deptJobBx);
	}

	/**
	 * 부서업무함 정보를 삭제한다.
	 * @param DeptJobBx
	 * @return
	 *
	 * @param deptJobBx
	 */
	public void deleteDeptJobBx(DeptJobBx deptJobBx) throws Exception{
		deptJobDAO.deleteDeptJobBx(deptJobBx);
	}

	/**
	 * 부서업무 목록을 조회한다.
	 * @param DeptJobVO
	 * @return  List
	 *
	 * @param deptJobVO
	 */
	public Map<String, Object> selectDeptJobList(DeptJobVO deptJobVO) throws Exception{

		// 요청 업무, 담당 업무 구분.
		//String searchDeptId = deptJobVO.getSearchDeptId();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		deptJobVO.setFrstRegisterId(user.getUniqId());
		/*if ("1".equals(searchDeptId)) {
			LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
			deptJobVO.setFrstRegisterId(user.getUniqId());
		} else if ("2".equals(searchDeptId)) {
			LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
			deptJobVO.setFrstRegisterId(user.getUniqId());
		}*/

		List<DeptJobVO> result = deptJobDAO.selectDeptJobList(deptJobVO);
		int cnt = deptJobDAO.selectDeptJobListCnt(deptJobVO);

		Map<String, Object> map = new HashMap<String, Object>();

		// 업무 담당자 조회
		for (DeptJobVO d : result) {
			List<DeptJobCharger> chargerList = deptJobDAO.selectDeptJobChargerList(d);
			int n  = chargerList.size();
			DeptJobCharger c = new DeptJobCharger();
			if (n > 1) {
				c = chargerList.get(0);
				//String chargerNm = c.getOrgnztNm() + " " + c.getChargerNm() + " " + c.getOfcpsNm() + " 외 " + n + "명";
				String chargerNm = c.getChargerNm() + "(" + c.getOrgnztNm() + ") 외 " + n + "명";
				d.setChargerNm(chargerNm);
			} else if (n == 1) {
				c = chargerList.get(0);
				//String chargerNm = c.getOrgnztNm() + " " + c.getChargerNm() + " " + c.getOfcpsNm();
				String chargerNm = c.getChargerNm() + "(" + c.getOrgnztNm() + ")";
				d.setChargerNm(chargerNm);
			}

			String chargerNmAll = "";
			String status = "0";
			for (int i = 0; i < n; i++) {
				if (i + 1 == n) {
					chargerNmAll += c.getOrgnztNm() + " " + c.getChargerNm() + " " + c.getOfcpsNm();
				} else {
					chargerNmAll += c.getOrgnztNm() + " " + c.getChargerNm() + " " + c.getOfcpsNm() + ",";
				}

				DeptJobCharger c2 = chargerList.get(i);
				if (!StringUtils.isEmpty(c2.getChargerCnfirmPnttm())) {
					status = "1";
				}
			}
			d.setStatus(status);
			d.setChargerNmAll(chargerNmAll);
		}

		map.put("resultList", result);
		map.put("resultCnt", Integer.toString(cnt));

		return map;
	}

	/**
	 * 부서업무 정보를 조회한다.
	 * @param DeptJobVO
	 * @return  DeptJobVO
	 *
	 * @param deptJobVO
	 */
	public DeptJobVO selectDeptJob(DeptJobVO deptJobVO) throws Exception{
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		String esntlId = user.getUniqId();

		AdbCts adbCts = new AdbCts();
		adbCts.setEsntlId(esntlId);
		List<AdbCts> ctsList = adbUserService.selectAdbCtsList(adbCts);

		List<DeptJobCharger> chargerList = deptJobDAO.selectDeptJobChargerList(deptJobVO);
		for (DeptJobCharger c : chargerList) {
			if (c.getChargerId().equals(esntlId)) {
				DeptJobCharger d = new DeptJobCharger();
				d.setChargerId(esntlId);
				d.setDeptJobId(deptJobVO.getDeptJobId());
				deptJobDAO.updateDeptJobChargerCnfirm(d);
			}
			// 겸직
			for (AdbCts cts : ctsList) {
				if (c.getChargerId().equals(cts.getCtsEsntlId())) {
					DeptJobCharger d = new DeptJobCharger();
					d.setChargerId(cts.getCtsEsntlId());
					d.setDeptJobId(deptJobVO.getDeptJobId());
					deptJobDAO.updateDeptJobChargerCnfirm(d);
				}
			}
		}
		return deptJobDAO.selectDeptJob(deptJobVO);
	}

	/**
	 * 부서업무를 수정한다.
	 * @param DeptJob
	 *
	 * @param deptJob
	 */
	public void updateDeptJob(DeptJob deptJob) throws Exception{
		deptJobDAO.deleteDeptJobChargerList(deptJob);
		String[] chargerIds = deptJob.getChargerId().split(",");
		for (int i = 0, n = chargerIds.length; i < n; i++) {
			String id = chargerIds[i];
			if (!StringUtils.isEmpty(id)) {
				DeptJobCharger charger = new DeptJobCharger();
				charger.setDeptJobChargerId(idGnrServiceDeptJobCharger.getNextStringId());
				charger.setDeptJobId(deptJob.getDeptJobId());
				charger.setChargerId(id);
				deptJobDAO.insertDeptJobCharger(charger);
			}
		}
		deptJob.setChargerId(" ");
		deptJobDAO.updateDeptJob(deptJob);
	}

	/**
	 * 부서업무를 등록한다.
	 * @param DeptJob
	 *
	 * @param deptJob
	 */
	public void insertDeptJob(DeptJob deptJob) throws Exception{
		deptJob.setDeptJobId(idgenServiceDeptJob.getNextStringId());
		String[] chargerIds = deptJob.getChargerId().split(",");
		for (int i = 0, n = chargerIds.length; i < n; i++) {
			String id = chargerIds[i];
			if (!StringUtils.isEmpty(id)) {
				DeptJobCharger charger = new DeptJobCharger();
				charger.setDeptJobChargerId(idGnrServiceDeptJobCharger.getNextStringId());
				charger.setDeptJobId(deptJob.getDeptJobId());
				charger.setChargerId(id);
				deptJobDAO.insertDeptJobCharger(charger);
			}
		}
		deptJob.setChargerId(" ");
		deptJobDAO.insertDeptJob(deptJob);

		// 웹메일 보내기
//		List<DeptJobCharger> list = deptJobDAO.selectDeptJobChargerList((DeptJobVO) deptJob);
//		AdbUserVO fromUser = adbUserDAO.selectAdbUser(deptJob.getDeptJobRqesterId());
//		for (DeptJobCharger d : list) {
//			AdbUserVO toUser = adbUserDAO.selectAdbUser(d.getChargerId());
//
//			String from = fromUser.getSystemMail();
//			String to = toUser.getSystemMail();
//			String subject = deptJob.getDeptJobNm();
//			String emailCn = deptJob.getDeptJobCn();
//
//			SimpleMailMessage msg = new SimpleMailMessage();
//			msg.setFrom(from);
//			msg.setTo(to);
//			msg.setSubject(subject);
//			msg.setText(emailCn);
//			emsMailSender.send(msg);
//		}
	}

	/**
	 * 부서업무를 삭제한다.
	 * @param DeptJob
	 *
	 * @param deptJob
	 */
	public void deleteDeptJob(DeptJob deptJob) throws Exception{
		deptJobDAO.deleteDeptJob(deptJob);
	}

	/**
	 * 부서 업무 담당자 목록을 조회한다.
	 */
	@Override
	public List<DeptJobCharger> selectDeptJobChargerList(DeptJobVO deptJobVO)
			throws Exception {
		return deptJobDAO.selectDeptJobChargerList(deptJobVO);
	}

	/**
	 * 보안 패스워드를 조회한다.
	 */
	@Override
	public String selectScrtPw(DeptJobVO deptJobVO) throws Exception {
		String scrtPw = deptJobVO.getScrtPw();
		deptJobVO = deptJobDAO.selectDeptJob(deptJobVO);
		if (scrtPw.equals(deptJobVO.getScrtPw())) {
			return "success";
		} else {
			return "fail";
		}
	}

	/**
	 * 즐겨찾기 등록
	 */
	@Override
	public void insertDeptJobBkmk(DeptJobBkmk deptJobBkmk) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		deptJobBkmk.setBkmkRegisterId(user.getUniqId());
		deptJobDAO.insertDeptJobBkmk(deptJobBkmk);
	}


	/**
	 * 즐겨찾기 조회
	 */
	@Override
	public DeptJobBkmk selectDeptJobBkmk(DeptJobBkmk deptJobBkmk) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		deptJobBkmk.setBkmkRegisterId(user.getUniqId());
		return deptJobDAO.selectDeptJobBkmk(deptJobBkmk);
	}

	/**
	 * 즐겨찾기 삭제
	 */
	@Override
	public void deleteDeptJobBkmk(DeptJobBkmk deptJobBkmk) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		deptJobBkmk.setBkmkRegisterId(user.getUniqId());
		deptJobDAO.deleteDeptJobBkmk(deptJobBkmk);
	}
}