package egovframework.com.sppartners.adb.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.adb.dao.AdbNcrdDAO;
import egovframework.com.sppartners.adb.dao.AdbTreeDAO;
import egovframework.com.sppartners.adb.service.AdbNcrdService;
import egovframework.com.sppartners.adb.util.TreeUtil;
import egovframework.com.sppartners.adb.vo.AdbNcrd;
import egovframework.com.sppartners.adb.vo.AdbNode;
import egovframework.com.sppartners.adb.vo.AdbTree;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("adbNcrdService")
public class AdbNcrdServiceImpl implements AdbNcrdService {

	@Resource(name = "adbNcrdDAO")
	private AdbNcrdDAO adbNcrdDAO;

	@Resource(name = "adbTreeDAO")
	private AdbTreeDAO adbTreeDAO;

	@Resource(name = "egovUsrCnfrmIdGnrService")
	private EgovIdGnrService adbUserIdGnrService;

	/**
	 * 명함 목록 조회
	 */
	@Override
	public String selectAdbNcrdList(AdbNcrd adbNcrd) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		adbNcrd.setNcrdTrgterId(user.getUniqId());

		List<AdbTree> treeList = adbNcrdDAO.selectAdbNcrdList(adbNcrd);
		TreeUtil treeUtil = new TreeUtil();
		AdbNode adbNode = treeUtil.setTreeNode(treeList);
		String result = treeUtil.makeTree(adbNode, 0);
		return result;
	}

	/**
	 * 명함 등록
	 */
	@Override
	public void insertAdbNcrd(AdbNcrd adbNcrd) throws Exception {
		String nodeId = adbUserIdGnrService.getNextStringId();
		adbNcrd.setNodeId(nodeId);
		adbNcrd.setNcrdId(nodeId);

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		String id = user.getUniqId();
		if (adbNcrd.getNcrdTrgterId() == null
				|| adbNcrd.getNcrdTrgterId().isEmpty()) {
			adbNcrd.setNcrdTrgterId(id);
		}
		adbNcrd.setFrstRegisterId(id);

		adbNcrdDAO.insertAdbNcrd(adbNcrd);
		adbTreeDAO.insertAdbTree(adbNcrd);
	}

	/**
	 * 명함 수정
	 */
	@Override
	public void updateAdbNcrd(AdbNcrd adbNcrd) throws Exception {
		adbNcrdDAO.updateAdbNcrd(adbNcrd);
		adbTreeDAO.updateAdbTree(adbNcrd);
	}

	/**
	 * 명함 공유
	 */
	@Override
	public String cnrsAdbNcrd(AdbNcrd adbNcrd) throws Exception {
		String ncrdId = adbNcrd.getNcrdId();
		String ncrdTrgterId = adbNcrd.getNcrdTrgterId();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (ncrdId.equals(user.getUniqId())) {
			return "자신에게 공유할 수 없습니다.";
		}

		adbNcrd = adbNcrdDAO.selectAdbNcrd(ncrdId);
		adbNcrd.setNcrdTrgterId(ncrdTrgterId);

		String nodeId = adbUserIdGnrService.getNextStringId();
		adbNcrd.setNodeId(nodeId);
		adbNcrd.setNcrdId(nodeId);
		adbNcrd.setTreeId("PERSONAL");
		adbNcrd.setNodeType("user");
		adbNcrd.setParentId("root");
		adbNcrd.setNodeName(adbNcrd.getNm());
		adbNcrd.setDepth(2);

		adbNcrdDAO.insertAdbNcrd(adbNcrd);
		adbTreeDAO.insertAdbTree(adbNcrd);

		return "success";
	}

	/**
	 * 명함 목록 조회(엑셀)
	 */
	@Override
	public List<AdbNcrd> selectAdbNcrdListExcel(AdbNcrd adbNcrd)
			throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		adbNcrd.setNcrdTrgterId(user.getUniqId());
		return adbNcrdDAO.selectAdbNcrdListExcel(adbNcrd);
	}

}
