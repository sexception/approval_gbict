package egovframework.com.sppartners.org.dept.vo;

import java.io.Serializable;

public class DeptTreeVO implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 트리 아이디.
	 */
	private String id;

	/**
	 * 부모 트리 아이디.
	 */
	private String parent;

	/**
	 * 트리명.
	 */
	private String text;

	/**
	 * 트리 순번.
	 */
	private int seq;

	/**
	 * 트리타입
	 */
	private String type;

	public String getId() {
		return id;
	}

	public void setId(String id) {
		this.id = id;
	}

	public String getParent() {
		return parent;
	}

	public void setParent(String parent) {
		this.parent = parent;
	}

	public String getText() {
		return text;
	}

	public void setText(String text) {
		this.text = text;
	}

	public int getSeq() {
		return seq;
	}

	public void setSeq(int seq) {
		this.seq = seq;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

}
