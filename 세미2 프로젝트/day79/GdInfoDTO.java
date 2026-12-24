package com.yong.gd;

import java.util.ArrayList;

public class GdInfoDTO {

    private int gd_idx;
    private int gd_tag_idx;
    private int group_idx;

    private String gd_name;
    private long gd_value;
    private Integer gd_stock;

    private String gd_sale_date;
    private String gd_sale_end;

    private String gd_title_img;
    private String gd_detail_img;

    private String gd_notice_content;
    private String gd_notice_date;

    private String group_name;
    private String sale_status;
    private String gd_tag_name;
    
    // 실제 선택 옵션
    private ArrayList<GdOptionDTO> optionList =
            new ArrayList<GdOptionDTO>();

    // 선택 옵션이 없는 상품의 기본 옵션
    private GdOptionDTO baseOption;

    public GdInfoDTO() {
    }

    public int getGd_idx() {
        return gd_idx;
    }

    public void setGd_idx(int gd_idx) {
        this.gd_idx = gd_idx;
    }

    public int getGd_tag_idx() {
        return gd_tag_idx;
    }

    public void setGd_tag_idx(int gd_tag_idx) {
        this.gd_tag_idx = gd_tag_idx;
    }

    public int getGroup_idx() {
        return group_idx;
    }

    public void setGroup_idx(int group_idx) {
        this.group_idx = group_idx;
    }

    public String getGd_name() {
        return gd_name;
    }

    public void setGd_name(String gd_name) {
        this.gd_name = gd_name;
    }

    public long getGd_value() {
        return gd_value;
    }

    public void setGd_value(long gd_value) {
        this.gd_value = gd_value;
    }

    public Integer getGd_stock() {
        return gd_stock;
    }

    public void setGd_stock(Integer gd_stock) {
        this.gd_stock = gd_stock;
    }

    public String getGd_sale_date() {
        return gd_sale_date;
    }

    public void setGd_sale_date(String gd_sale_date) {
        this.gd_sale_date = gd_sale_date;
    }

    public String getGd_sale_end() {
        return gd_sale_end;
    }

    public void setGd_sale_end(String gd_sale_end) {
        this.gd_sale_end = gd_sale_end;
    }

    public String getGd_title_img() {
        return gd_title_img;
    }

    public void setGd_title_img(String gd_title_img) {
        this.gd_title_img = gd_title_img;
    }

    public String getGd_detail_img() {
        return gd_detail_img;
    }

    public void setGd_detail_img(String gd_detail_img) {
        this.gd_detail_img = gd_detail_img;
    }

    public String getGd_notice_content() {
        return gd_notice_content;
    }

    public void setGd_notice_content(String gd_notice_content) {
        this.gd_notice_content = gd_notice_content;
    }

    public String getGd_notice_date() {
        return gd_notice_date;
    }

    public void setGd_notice_date(String gd_notice_date) {
        this.gd_notice_date = gd_notice_date;
    }

    public String getGroup_name() {
        return group_name;
    }

    public void setGroup_name(String group_name) {
        this.group_name = group_name;
    }

    public String getSale_status() {
        return sale_status;
    }

    public void setSale_status(String sale_status) {
        this.sale_status = sale_status;
    }

    public ArrayList<GdOptionDTO> getOptionList() {
        return optionList;
    }

    public GdOptionDTO getBaseOption() {
        return baseOption;
    }

    public String getGd_tag_name() {
		return gd_tag_name;
	}

	public void setGd_tag_name(String gd_tag_name) {
		this.gd_tag_name = gd_tag_name;
	}

	// 기본 옵션과 선택 옵션 분리
    public void addOption(GdOptionDTO option) {

        if (option.isBase()) {
            baseOption = option;
        } else {
            optionList.add(option);
        }
    }

    // 선택 옵션 존재 여부
    public boolean hasOption() {
        return !optionList.isEmpty();
    }

    // 무제한 재고 여부
    public boolean isUnlimitedStock() {
        return !hasOption() && gd_stock == null;
    }

    // 판매기간 확인
    public boolean isSaleAvailable() {

        return "판매중".equals(sale_status)
                || "상시판매".equals(sale_status);
    }

    // 선택한 옵션번호 조회
    public GdOptionDTO findOption(int option_idx) {

        if (!hasOption()) {

            if (baseOption != null
                    && baseOption.getGd_option_idx() == option_idx) {

                return baseOption;
            }

            return null;
        }

        for (GdOptionDTO option : optionList) {

            if (option.getGd_option_idx() == option_idx) {
                return option;
            }
        }

        return null;
    }

    // 상품별 회원 구매 한도
    public int getPurchaseLimit() {

        // aespa 공식 응원봉
        if (gd_idx == 3) {
            return 2;
        }

        // 별도 제한 없는 상품
        return 99999;
    }

    // 해당 옵션에서 주문 가능한 최대 수량
    public int getMaxAmount(GdOptionDTO option) {

        if (!isSaleAvailable() || option == null) {
            return 0;
        }

        int limit = getPurchaseLimit();

        if (hasOption()) {

            return Math.max(0, Math.min(
                    limit, option.getGd_option_stock()));
        }

        if (isUnlimitedStock()) {
            return limit;
        }

        return Math.max(0, Math.min(limit, gd_stock));
    }

    // 상품 구매 가능 여부
    public boolean canBuy() {

        if (!isSaleAvailable()) {
            return false;
        }

        if (hasOption()) {

            for (GdOptionDTO option : optionList) {

                if (getMaxAmount(option) > 0) {
                    return true;
                }
            }

            return false;
        }

        return getMaxAmount(baseOption) > 0;
    }

    // 구매 버튼에 표시할 상태
    public String getButtonText() {

        if (!isSaleAvailable()) {
            return sale_status;
        }

        if (!hasOption() && baseOption == null) {
            return "상품 준비중";
        }

        if (!canBuy()) {
            return "품절";
        }

        return "구매하기";
    }
}