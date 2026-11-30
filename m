Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050083;
	b=grrXN6+qkzEjpYTn44xlKlgiksrFz3crZLhUnWCeNoXA+TA2UbmXRhRiTW/2R1YTEF2c
	 nlVWlvXJcpGe6Ot0xbw5bwIMv4nHmHfdLR829uMpw8KpayC/1Bps90j+cBwAKMtmd1qX1
	 PHwbpuVchwzpJkuylGXKhbIF2dU4Y72iBWwDi3bQ9LnoqYGVN/mWyl+B/fXzTarTp5idR
	 Q/VlXvuNhB74aTWI0rhQg17g8njShAAmzf+fE1wufD9+YFuF0ZQOpCK5lmjVEYHA44OOT
	 Cr07G2uA4NhKZjaXXqEEp0n2ved35mipL0VAH20W63Vu+WHZEISns/+LA3zKL3uZvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
	b=0kUhBfiki9QWmw6wMM7dkdBJ6XmaLyRAD///uEVdlicbkLbk+gxSQySeL40fL17owc/B
	 Aa/Vm5zGr/q0CVrInLRzf41B0rMgvdjdCHzEQWfh/pRyi7JoN5QmZHalcB4JmuSMnBxlG
	 eaIFyaOiHlnJDKtrYSVECkcNZHENl1h+gMYY8eXhbQixgG0gkIiowFMe0NlTiHExK3DKM
	 HWB406KGtclP2REnQNC42bsivM0eQ30GmSwSOixJBW2SQcY4qPxZ0j1hANOmX2JYtgRq+
	 l0iG3NLfIIitmmtXDMhtqMKg/18Wj/Wn6DWRZdmX/eHVaUXEfBgtgiDRuhbvq3pXZ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdVjA1mV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwSqNq9P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37315606A331
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37315606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdVjA1mV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwSqNq9P
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Owb2205957
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=; b=mdVjA1mVWz5gSYZ7
	14ZpNjMuQ7c2tFJk1mrT/HRrPnryt1PLaXcqX513hh/emT0s6RedjJEpdQ7bc+Qb
	WtgjmZSq1MiY7OwGC+TedIBitCgvXs+gBAAPS3mXSCv2nEd/BaHYWyYW9sv8+I23
	OpTV1zxwkxX865iiI52cZw16DwaXr+DXc5dG3LtUoI/SSaIqjdsOEWYhp8sp6vHC
	Hfiwizot5qcBacgA9qchvcPn4ZrAFC9DmZjcNl+ypMPzjXzOkGCvAs6FQfo6k0/K
	0bKAUtm9vXDq6R5RVf11oOMVC4RbhTDzn/QsPv8YvBsgbvBI6CT82X+zJJPENSfb
	7QXPNg==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfsqn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:02 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4d9d2e261so155263987b3.0
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 06:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050081; x=1796654881; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
        b=DwSqNq9PDM040TH28kAEhcy2k+OrEippmXKxm8zP9fYv2qmdALOtbXS0vhyYlPwZt/
         2BAu5aKKrOklhLw94d+4/20MvP0LQCvXiqSH62+jO/keUvaUnlUBjPO9s7jwNSKVAWdM
         2WYNH3F0fwguJNUpcXyAoOmGdWawMNEomEptxlscGMCdjjYT53HDkIdd4OSP+8/KS1DP
         gG8UhSgpSkRi4E9ZTkXFD7GbrD1D5299ys8wlExJxSj7f5V/mFPP7iiTu2BhZ1BSlZ6I
         0MVb7evBZkzG8sL+X3wT34OMhSGSKyhrjgdYVPysBi+cN7slsCoy+0CY35NbhfQqpLcO
         gvsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050081; x=1796654881;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
        b=dVOzakjmy7dmqBgjG/P1U4w+Z/rxC30k91zZtxZ3aQNFx44Xog23zjtGy1m1hUC1Hk
         hEW93CMgeXpknfzsFY5+/VNPPlyPfx5Y/DXJ3MIMjKz/RlXJEOFBNR7KJmBcyL03yAa0
         FwHjeXb1GsLyfB1UoSj85pT9TiHqkBLHViUHzlDzSwb0mPyyJFnPCjQ6uACP4jgRub9X
         FBDlXzrSG3f8bJYkk6HQ93dNdnhhKSYVpUkpcUH3McRRCTR+DjEngMmE8aLzBbLP6lDd
         FVy+RLCXQUtr9zSF+EqWTCmppawXjzJcinGdPBA0tNas45MtCEfyotJzXhSNQBTQwQ3d
         R6HQ==
X-Forwarded-Encrypted: i=1; AL+hErHMeNJYTBRPFMGK5BkQfhMb5/4Y+nSTexzAKGJ5C4+X0ZDWPaLbKYqKjXxYxPfynbUhd2udcigVy8cImA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9B+Ht9eWoPbuMLMAiE9iD6BpJliWnIFpFbTYwE5tGMrlSVKUB7
	0FV3jtHRdvw8vEKXwkIIIYxQYC+vWI5rbntJ07l8SaqbDhAcckuaW8EeTVeMGTpjE3eLXpECaE8
	0yJ3/NHbmyuf7+OtDyJiCgf3ChRpaw9uKKD1NkbNt/XGxGKnUg68OZpkhgeKg59NCaw==
X-Gm-Gg: AZFdTZc7YmcLxcw8Z/wc2U0FRXup9luih5YFDf+HKQCHVzJU8qOuCeJtS+d4FAF2u7D
	HGb8y5ptbVmQ6Wum9WRe3+4qOgCTy+IUBh3JphV/9LGHyXOUbM9sj2pwfrCEm4KJ0/2+tlfrNDK
	xWTqkxwhDEPb5R2LIVrQoSS1mej6w26rbVA8WRlJT8V9u/WJY5c5UmabORMFvIo8Ov9EAv3O+HY
	1xJ6zMfBUngYzD1zclMBiXlHtW3b3scKBguau2LJkIH2HC8YlnDftla4riYFPYGa1SUB9Qadn9X
	KKFnaDUTxhxm914PPt1pGXgF6OhqzMUG2PlY2xKG9EKGoVr/YRPrwJDfY3S5CtTIXq/r9+7nFjt
	WZM1/SfmR2b6Q5FacO9n1twFToDBunhGM3TXbmZpAqDqAOSj11itL+awadOp/xn6iwgF1+N70V8
	1/WaxODTi748wgPUjxPSCj+FvPSl2kAN93BNuqq0JNoDFgK3oZP7X/F4w57oYmix0=
X-Received: by 2002:a05:690c:9b01:b0:8a7:6a41:12db with SMTP id 00721157ae682-8b52032b320mr127457917b3.7.1796050080966;
        Mon, 30 Nov 2026 06:48:00 -0800 (PST)
X-Received: by 2002:a05:690c:9b01:b0:8a7:6a41:12db with SMTP id 00721157ae682-8b52032b320mr127457657b3.7.1796050080595;
        Mon, 30 Nov 2026 06:48:00 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:47:59 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:50 +0100
Subject: [PATCH v5 01/10] lib: string_helpers: export and rename struct
 strarray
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
Message-Id: <20261130-fwnode-for-each-prop-v5-1-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1964;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=hYScHpsRvvGBrMd1w71TLaQh4T+I7gIpjdQzKJBQdf0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYyasuiURyDM+ZI1JDwOGfRVdbOmdki4oLood
 hW/Ztce5TeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmgAKCRAFnS7L/zaE
 w3+wEACjWNZtmZ253+H/f+lXCqFwcXwsX2aLWHyDhflcZwJI76A+hyHi/QhPkKvYXqqUrORsFge
 Pc5ORQaXu9GP8KN8i1lpM6630OWft+nv3Nfy3z/9XBMSGGrL5OxrGkp8zft9vrmsS0wuFeutIuM
 stxP4ehQVmL1nhqYDyFI+pjtrEpWtO040g5XyfP3B2uFtAHsxl/S7rTUUH7Up2EyOpp7qa6oxPk
 CM9i5jzsyYK3TyPbRtHOTyTjWMbv133RUkH2kAMJehcs9bHaBLPu3Kk/5RuaP8e3sI/24PB/FOe
 T6rp0UhRb9b+E28KFintCU1/s6hOSIF1XyCRRdBgsc1yVMEwCQXKg45hYhGf9VkoeW9jDOasCLX
 uLgUdnETco5nqVyEulE6kTyYPvdF9yoBVPT7OX2ohmbIMWAoE5iXsuHg9zjNxEmxw6ys/pAcCNg
 slzZ9ge5tP6zJEr2JHYC6dZ6abrwytpZb4ezVZdWaWiiCi/bUtihlMowgXmtznvl53d0VANgPQO
 BnGDD0pwnG7Wjd74xMYSBZt8OcxQ6hSfqhh1kzPM4pnrCQIaBXzXuxUwDbuZsQg9jDQeakm0VF9
 GSH3JTxslRBQuvnlmzr1yAx5j7YQk6zzoUpZ3K9nCql/7FeAO6rsGE12wIUKsfXeNjnb4wwmv2B
 qtL/wLUDGg3DiSg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX7epV/ImCw9qN
 kz+BWFyHcoBCjwzyY0oQ3tXljVii0jTEGlRINeBm023ZaEmogi/lRpVzM3No2rN3p0WQvrn6VaJ
 9CcANSaZpqrmdHsFdqPzwc7pRzOka4Y=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d8ca2 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=NBg0Ud2t-6tr7aH_vnkA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-ORIG-GUID: JELPf6ic3QStAvtxEQUKH3xVQB1Agztb
X-Proofpoint-GUID: JELPf6ic3QStAvtxEQUKH3xVQB1Agztb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX85Uau2zWWFms
 0QFUAIdyOze1L9Z7Pi3RiQ898QWsZ0B5qUrZJCJJyJIFBfNFSx5b8y/F6sTRri1PepaET++vI/a
 XOtP+WT+pAmV88klf9c4O8fYh8/Nx8sxa56j0Q6BTwdhXYHH9Kj8oiGAlTwdn6/YC3541guSzVl
 ye1oH2O7ovUm9XGux0ZhMyi5U10fadYuQb91sBoS50YaMHoY7beh3pRD9ivnoMgn1WZsS6kYDlq
 Tj6hXJ+zsKWwqEFNWsVf9oCtYuWTjVveJvaqaa5whEUy9Z0xDVzVIdmMYYqGRY1PKrtZ5epcknX
 341yxhEYTpBr7XQcY17kSH8s/fsA591yDg4ZpUwfioJr253u3izSrcJcRzJKgNZbp95+a/8IxJn
 h4ZsKAXnPGkVj6uLtu45oDxCriTGg+yDKqD7/t5bPNjaKCo0wXw3gQwpB6XO1YlG6RYNMyUO4Rl
 wGGcemgHkne3L1B+dlw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Ahead of introducing a CLASS() for string arrays, make the existing
struct strarray public in linux/string_helpers.h. Rename it to kstrarray
to avoid any potential conflicts in the future and make it clear, it's a
kernel type.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/string_helpers.h | 5 +++++
 lib/string_helpers.c           | 9 ++-------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/string_helpers.h b/include/linux/string_helpers.h
index 3fb88a1e989833ad5ea1a46858efa16e3971bf08..c9f08066439bdd33cc26e2054dbe1ba2e867aee7 100644
--- a/include/linux/string_helpers.h
+++ b/include/linux/string_helpers.h
@@ -116,6 +116,11 @@ char *kstrdup_quotable_file(struct file *file, gfp_t gfp);
 
 char *kstrdup_and_replace(const char *src, char old, char new, gfp_t gfp);
 
+struct kstrarray {
+	char **array __counted_by_ptr(n);
+	size_t n;
+};
+
 char **kasprintf_strarray(gfp_t gfp, const char *prefix, size_t n);
 void kfree_strarray(char **array, size_t n);
 
diff --git a/lib/string_helpers.c b/lib/string_helpers.c
index 98d6ed0eaab7e9f3d54e420c404629a28b925bf4..8ec7ff6dac1212fe8a1f242654944ba6e5568e20 100644
--- a/lib/string_helpers.c
+++ b/lib/string_helpers.c
@@ -804,21 +804,16 @@ void kfree_strarray(char **array, size_t n)
 }
 EXPORT_SYMBOL_GPL(kfree_strarray);
 
-struct strarray {
-	char **array __counted_by_ptr(n);
-	size_t n;
-};
-
 static void devm_kfree_strarray(struct device *dev, void *res)
 {
-	struct strarray *array = res;
+	struct kstrarray *array = res;
 
 	kfree_strarray(array->array, array->n);
 }
 
 char **devm_kasprintf_strarray(struct device *dev, const char *prefix, size_t n)
 {
-	struct strarray *ptr;
+	struct kstrarray *ptr;
 
 	ptr = devres_alloc(devm_kfree_strarray, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)

-- 
2.47.3

