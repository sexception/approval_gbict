package egovframework.com.sppartners.org.dept.vo;

import java.io.Serializable;

public class Dept implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 부서 ID
	 */
	private String orgnztId;

	/**
	 * 상위 부서 ID
	 */
	private String parentOrgnztId;

	/**
	 * 상위 부서명
	 */
	private String parentOrgnztNm;

	/**
	 * 부서명
	 */
	private String orgnztNm;

	/**
	 * 부서설명
	 */
	private String orgnztDc;

	/**
	 * 부서 순번
	 */
	private int seq;

	/**
	 * 부서 삭제 여부
	 */
	private String deleteAt;

	public String getOrgnztId() {
		return orgnztId;
	}

	public void setOrgnztId(String orgnztId) {
		this.orgnztId = orgnztId;
	}

	public String getParentOrgnztId() {
		return parentOrgnztId;
	}

	public void setParentOrgnztId(String parentOrgnztId) {
		this.parentOrgnztId = parentOrgnztId;
	}

	public String getParentOrgnztNm() {
		return parentOrgnztNm;
	}

	public void setParentOrgnztNm(String parentOrgnztNm) {
		this.parentOrgnztNm = parentOrgnztNm;
	}

	public String getOrgnztNm() {
		return orgnztNm;
	}

	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}

	public String getOrgnztDc() {
		return orgnztDc;
	}

	public void setOrgnztDc(String orgnztDc) {
		this.orgnztDc = orgnztDc;
	}

	public int getSeq() {
		return seq;
	}

	public void setSeq(int seq) {
		this.seq = seq;
	}

	public String getDeleteAt() {
		return deleteAt;
	}

	public void setDeleteAt(String deleteAt) {
		this.deleteAt = deleteAt;
	}

}
