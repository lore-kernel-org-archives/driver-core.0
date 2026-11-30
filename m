Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050085;
	b=yPrR/GK2GGLpXLZYeFVf98vKkgXqwkj+YOqNF/s6YEsiw6VkTZW691r1/HockCNTL2j7
	 /7sXNk5MHYgOOHwh1PNzPbHLlUnzlslN+1FTh7pYK22vEPDxQP2H6n+nx2t84DCsuwEZJ
	 3k1CcM3hyNXgt4MUEmdKozdvBxOhw2i+SMaqXBtHjo0kA5IN7eFuqw2q88j1eZaLoXp3l
	 7lgfbwHbRJZ8s0NbL9TDiG/vqjbcafxF9yp1dHYeJZFF/FGucYu4YYdr3fmCsERO7/Vrw
	 9k1ZH2IhGL5HK9/C4SE9vkYi7H8nRMKC7XmWY32KoUMnbory1IYFGCXemIVWkuChKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mRIovGB/GYq3DzNOvm/z3TLZdByFS+QCwZOU22JFuqA=;
	b=PtsQbY2vgU9RNErO3xqtvC9RPFyI2tH1rAFRurmY/BjfSVqYU0zXZSP942oEh3fWY+Vv
	 p0nC7vN20zm6G6FJiI0iNcW/eGm2y6KVx+2S3AoZs9LdzlVxhc/vj30RIXpKnZQrh4GjN
	 7eslQb7nzmqfd9rBWg3KOUtFY3hfC2jPMRQIiS/oOIdGVgnXrR25jVpLv9W9QBh2sb2wy
	 Z3vc9bkUwooPh58tGJ//UaW57YaO7Gi/vyBMESaeZdIgZBByixkClkxhMm1yFRHqCLhVz
	 5TNSFPtyIrPXT6T9SuPvMN9MM+cEDAgVM7oc1gcG8XV6HtWIDtWtq5lyttmQ3GZRuIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ewVJkgx0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fNGhmaT4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F52606A69C
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F52606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ewVJkgx0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fNGhmaT4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8DUd1056878
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mRIovGB/GYq3DzNOvm/z3TLZdByFS+QCwZOU22JFuqA=; b=ewVJkgx0jqs603xv
	fw3hFxB1aTGkni/OUIcp+Un6+1j3tN3GR3hSVUIPdYoy15cmr0DN7NZuRZT9PU0p
	LVukkIXmWVOaEIVDhjISIwA1eZVD1owyO1BHM4CFzVsJl7Q5YXStWyPCKulDtRCQ
	dpv2XwlWLRnSCyTR72Qr6gm2Hhtgmczk2+bNg346NWzxnkdoSENPulw3qswOwBGD
	e+v2165mlYM/WQede9ypCosAPBi18UywlpJqmcy0+yqIkKYvu5V2xOsPFYUHzqW9
	efROijnkrLL2ixLgWUKt5JtBg1OuY5bNSSZjygRPopCOpI0P8BzGQUyWiIt7swI8
	A5inog==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhs9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:04 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b50256700cso148696857b3.3
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 06:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050083; x=1796654883; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRIovGB/GYq3DzNOvm/z3TLZdByFS+QCwZOU22JFuqA=;
        b=fNGhmaT45uVrTiBfB2mFbNKTjN01Qa+s0+GLuYRmLtdYjlXZYf3Ol72o/Jd4K02mun
         BxIz2HShXPhfWp3o3e7PmrzWBhsMLMEux8hqvSnSlasvR2HYaHOe8OJ5MiNpk2OD6yUm
         sBkaLPgNDpLIQQwdrogTLnum+/IuLhaJOXv3ph2/CZTlaaoKFvsap2tEWJ5OgkFX9/HV
         BbRhii7qw9tOv01H5TgxQq3lkb+H9CkrQgN67wApHtW71K3A1jw0pLbTCq6YJF108/4O
         MMUG0nBJskMTGVAuuS7/j50Zemf7LBbN7IDp0XdlnvkJt0GE6m7ms/adwOGzVAdbmJd9
         nwXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050083; x=1796654883;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRIovGB/GYq3DzNOvm/z3TLZdByFS+QCwZOU22JFuqA=;
        b=uWpbAWCipppBescvfR8AYtKc+TSf4Dc2vJxGwVyKakCSsgYF10d095QIqwlZFFRHVg
         ffH875P+PDweg7HQ3EQePesOPST+SevVPeICzH3ugl9lcGSKoNYQa19xVC159biTgd89
         vIBmJ8zhY8YYZ1wV9YWvMJnyuTxAgGwz33vAwhT1KuWpPTLtKRncEL0nKfp9Zg5+M3Ju
         bjIvgnpBvxHwaWYtgVL+t/cY6wzi/AS1pY+0hbA8IPGxHtJ+iuKlMruwyMAuRWQltdaj
         ucSSB4O4YVGn6BEvuQo80ivUdYRGNhxX2E+6ekBXTltqsFfpkvMrLuGKz2Siv6NPG/dL
         dsUw==
X-Forwarded-Encrypted: i=1; AL+hErEEazjbOdcigyf88T4vtH9jNIIFUfaEfPhDTM415XRQUU89a91q+FvRsx6rh8HdtnuZfyszo+rQYqwOLw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9LoiGGfQpWpvoPn3l2q335yZH0gtADUr0tRf9LlNCjPHp78AIU
	KDSGZl4dkHGYsutH8OEirMLeQICXVNvHaBOlifAsXLAIgqt2k8HO6z2woQ5XUO71gNxdTLirl48
	7ixPrSWJUTDVESJ/HQzVrehWnEv7L8ymcD1l+Q6yujuFMrg8+OPaXfSCdF/WZScBJlw==
X-Gm-Gg: AZFdTZcWJ+EikkZxPRRl8jec0xhJAYQUpqk1BrpQv/Ah5DAtJBS7Q8dQ1i4iyhqyTae
	unOhuh/GsN8dGdMT2AT/zQ4kVGAn8Sbp/8l9ZbEMC28sRp3q06ar42UjzAy4e9cQEcgV86csckk
	EVakFcWLuSe5ty5LG1ldF3WBTuIivcH0252xmFbxhb6akeWunIVcHB8lh+De8VDlNjQQ2+rObw0
	BinXo4EfGtzYMtfzE1Euy8MQ2lXKtWzigSMlkbc+yP3Xp1SBDAd/+tS8yNsCYn++eKA0TMXSe5e
	pFFjWAsh0MtMBVhf1bCJrS+DJPjvzkkZtT5Twp40fRKDDltMEBJUiNFJ8H44iM6sNU/3hS+OqWj
	xSYfGotqQ+GoddQSd++BmWkZR+YROYCaeH0slCGpx6XLC573GLuYHSic+ZHdA6vvQISDxxT9dWw
	GF0mScxkJ2VJ972Jk9FWSfP6aVzWLZOr33FQQKg8l8IotRRVdjwhPH9OS+LGaunfY=
X-Received: by 2002:a05:690c:e3cf:b0:8b5:6bf:c396 with SMTP id 00721157ae682-8b52051dd1dmr128206047b3.67.1796050082996;
        Mon, 30 Nov 2026 06:48:02 -0800 (PST)
X-Received: by 2002:a05:690c:e3cf:b0:8b5:6bf:c396 with SMTP id 00721157ae682-8b52051dd1dmr128205917b3.67.1796050082597;
        Mon, 30 Nov 2026 06:48:02 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:01 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:51 +0100
Subject: [PATCH v5 02/10] lib: string_helpers: implement a CLASS() for
 string arrays
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-fwnode-for-each-prop-v5-2-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1284;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=JgjwkDVUHWhy6uin4cUa0Wd2V5XuhJ8xnn7npsp7KAA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybkpVbKM2WioecAAovg+f7TCg+tE0LwK3P4
 +GqV3EWskmJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 wyzID/9QaQdU/mJT1niAGUo7OChVMtkwOL6HTqajxitYvDyOEOXkrGeyD6+affi4I9mWc3qqMaV
 EORAS3SozoSURC9tWoOGvxGldNf8X2fIncOL0epRJ7CjOMGjJOQd/x4kzGOMvp2m7hVXPseNq3H
 03lI/N8h0kBtp3p4XLjrEU7yTM/EThswB8aYkK+ckA5BygdG2IlOJB+Wpe7gIATwlbJ6FdbLjrt
 uJsII4L7eQ97VJ0SVM9ynDlzjmaUu7GD3T/1obCNHwInTf0Tlo63ZnSrpWZHkO9WsL+fCDGJSpr
 TGep31xyfQbzD34MRmKeGx2YtXaewoqn5IJkPEMBy7GraEWSf7FJGe9HmZrcSIt95+LUUFzxKOX
 8H72GalI4iOXzVKX5Y4v7U+Nvwg0h+MrAdj8g9gUUehXDrLllni7tE3K7ASgaaDrOKMhhYnthKo
 l3dEqvlf9AaXKCW15PMLsobwQH/K5UJNNncoQCSs3BfFqOjraV8B/nmHGwafCaphRV7951mOQmk
 RkiP4AOAHTOMvkEwyqdoG2J/Q6ZjdKfV2zrzAlhwAILKdtHGL0QO8FUpfjBbP+ciA0iEe+zeW4C
 anqk1XIvE5iIaPtElR0HjCYeAF6vDIfsfW0CLxLOxKQJNvueLtYn3CP8prOclumoNa/ok6Merm4
 ++Sg/VSc1cqm1pA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX+WVEADaVX1wl
 Wc7SMUEYlfSn0OGMa/G1O/8xG+lfHdTdAEC1/zgrbwVs0BnHcw3aQhQ4NfajfRgUw+AgH4YWDz2
 iCjQxNUAhIsLBugnSmM12qiNgtICLJKX4RKapSmoUPRLoFH6KWoWArtf0wq8O02N0pnZrUxdnRT
 3a+HiJrxTSKQ2mmBmk7aI61w8K4c5us0L0pCjl8oe0dIUccXvfa+EZtw4DUkriekBC+Zrc0YBXP
 mg4RPw88OEd3elEV5CD4NI9JatxP4MXcENHdl9aylCUA96K10nFpRB+UXc2hXgPL3BRlm7a+vdL
 oxr64kmUNr2bUAh81sQknxgLTtLgTmSu2GSvkTyaQS4eZU3ZMVsjxKj7aHmgueklQLN02z8wot/
 2fV1tjIECnWa5dAP5kYMrdVpv7v/ahASXBOuYJGkhADduLAKf8I2kV2YjjGqI3I9A9h/d8Cu3ZB
 N9U/ygIDh57XOre5XJg==
X-Proofpoint-ORIG-GUID: kJRCoyFXmdSz01W92YY-YzseNPKZkm5t
X-Proofpoint-GUID: kJRCoyFXmdSz01W92YY-YzseNPKZkm5t
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d8ca4 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=lR0QwHyGZrhmQDu0ocIA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXwlzNYUtV1D8b
 QtXYJO5FEEk86Kqhv1Gq5sa+nRgee0210M6e8kVunMOBp6axdA8wqEKIA9wYzlVGuTx8gE70IBF
 rhhwrANVYVyLQjIfz1WfCFGMRVn9BcU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Provide a CLASS() for managed arrays of strings. It can be used for
automated release of temporary string arrays when they go out of scope.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/string_helpers.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/include/linux/string_helpers.h b/include/linux/string_helpers.h
index c9f08066439bdd33cc26e2054dbe1ba2e867aee7..4db73bc7d4623cf45954cc8794c5baff6fb23241 100644
--- a/include/linux/string_helpers.h
+++ b/include/linux/string_helpers.h
@@ -3,6 +3,7 @@
 #define _LINUX_STRING_HELPERS_H_
 
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/ctype.h>
 #include <linux/string_choices.h>
 #include <linux/string.h>
@@ -124,6 +125,12 @@ struct kstrarray {
 char **kasprintf_strarray(gfp_t gfp, const char *prefix, size_t n);
 void kfree_strarray(char **array, size_t n);
 
+DEFINE_CLASS(strarray,
+	     struct kstrarray,
+	     kfree_strarray(_T.array, _T.n),
+	     ((struct kstrarray){ .array = array, .n = size }),
+	     char **array, size_t size);
+
 char **devm_kasprintf_strarray(struct device *dev, const char *prefix, size_t n);
 
 #endif

-- 
2.47.3

