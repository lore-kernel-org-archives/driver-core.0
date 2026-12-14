Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260349;
	b=G/6RZrwl2ooBmLbtHIjegZNWxhLyaBpXlG7VmUvD9X+DiJjcDIuRvqi8IRJAzn2Q4m23
	 jOO21OgF7PCZhWDPOPBu1JanNabkfwRqYagK+u5Im/7r2eD2af0HeJI/jyOPoWsbBNVF8
	 6TqSD2H9xp3DdVn/XPYrbTdabbQqITUPFZA0Hxwg/WipRZM6T04VinSFJa5mU6Q0yxYle
	 IM4sqMndLWp/rUL0ZTgIuKHAKgzG4YYWI0cIHwkyqZ8YwHKQMu6cM2rXzPrw651VcOzk7
	 KjfQdfHN0OHLKLPrfplHWF+7CWLLUwWu4zA+SA/RLuLUt1Jrsjd0mSpGBp8BrX0tVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
	b=ds6KoNhcBsHofMmFvteHju1Q4LYmJ32Ak/8y6PC2h1OzX8kUaMcXlMkiQXUnEeEx4bNm
	 rSNQyKW4MFg926tm3XqIvBUtFIbQ0OLd1MQXrxHGM9ijFp4tRO7CWIIrh0FFnMWk5kPjk
	 XcSmiUHZ5JYRezfy4BMXY3XJOnmLRTlCehAED9JFbrGnCb2aJsrMJyT0/59H5AsTAsCwU
	 TrwzBtr85jhmoyltBcxzFY06Dp+qv6NUm4RNSTtIC6buwxwknfN3eUquLB3GirCH1mmjJ
	 ZlDHUcJTmYv4sQYEZMNAkHymW/7/5Xjmq1cs01A544Sl2p6k7N/RRV4738lIBH0GKZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZOnhqAl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYVNJrSl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA5C606A330
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA5C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZOnhqAl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYVNJrSl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkdqI2298554
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=; b=gZOnhqAlIzDyqO3i
	qmN1gOXcj+gCUhPnujifealJCuzcRiS6WlCd+ILiqJBz/KgJ5oMI+3ywslpLpst8
	8b2RTgtwKWKaVR0y79Snp3OGrFOUdlXK8joHywEeLZz1SHIXoBYwyP8+c8Rs5zJy
	IpO9qwo4CL9ldSLssOHGC4RoGl2hvxNitrga47zyTBlFtDHS3FLRSvPq/h6/fQkj
	9jwtWm93Yl+RZkrerUmkHoaoGmF5jJRWYubudPNZRumYxzRFdaupoJg+K1YVhOk8
	HhM796fNEvzmkMmQkaWeokX0g8EJ5kiMMLuofaln0o1GAUUGduLDUtL1XGaL151h
	fLdPYA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu98fv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:59:08 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so6555609b3a.1
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 06:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260347; x=1797865147; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
        b=AYVNJrSlBX3TFv5laHflomuph8Ypx8SfDAlKEZeHWoJdqrwVfXDwpJw+JuWSP6z1K7
         9tyOeeIkDBgB5r1aUEANCLB4Mdbygzr7Ksaz/DbTBd07SpqEd8pQbXJTj8BewJdrlfBe
         /x/uVyxI/ykLbvX3OFwBXaXS5ySb2+2PQhrJUZp7UqGnXifaNV9ensQn8EIDtn03plmv
         vla7AXNKLgLVYxF7XJZckMpeCjamDUatSkcPupepNTZpOxuaz1MiFHSH+JjjM5fDqLXW
         chw/ZJjzApKerySu6cShwqT6l3gcmzC7IoWEb3EZiGJRvLwekvddy1ImFoFmbL2xu9Qo
         YhlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260347; x=1797865147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
        b=NpVadsMgd9uQE7bFDzLInb4sYpcqncdNy3uULEl/i2VEkBP1jurKqZ7/cbj7+oOOje
         eaog7+0X7FOfgXWZadrNCP39unB7ODV1112bo5iobhCkDW/QEQxwLhWER+Ii2kHlWwDg
         nuc3yy/50OgwtskTmBpLYPumwla9hBA+nQqoS4lbHzCilNRFTbcvtTYpG5o7r4FRCQNX
         Jr/hzzkVlQ7Tsa0B+kLt4ym3DQGOntw2YQFpT6lfp6UHOHODGgP8RP/1OOsRx95zECql
         YbVf8qETZecOfceAYuL6SpACOvERxT3IcEFPu3EVwIEi7yKnDuO1Lqgv4FlojfvvkF5Z
         gPwA==
X-Forwarded-Encrypted: i=1; AL+hErF3Hg/a69C2c8J2ZJp8tpz/iOW292rNM3IlrEnloX3Vhhyzt76QCOC3STFKLCUHwJ6UtQdUWc3816zVxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEgegihMXQU14XcvWm6NYVw875HlQHccGgFRqDynUFXRKDFduk8
	CD4/5CCWx3p6GiFo3q8pqtgjhH4eCeA+NxZ3Cw2KK24quBMhIIaHBEUvNA3W2AFlgMcLgsCRksa
	wiQnKXXbE0HMBQgFIE85FkE+Zj+tlK8jKj6aXzDT2C1L0m0reSiZ+g4D3BI91zbXxng==
X-Gm-Gg: AZFdTZc8sv5LHQhr0Bop2D68Mykn4/v54fQQxVUv3Y+XhPaDsxjgvPqySOkpMiXPGCv
	pHYqdZnWeFVwzSVBMILuYRqE3MLtdfPwWp1jt+K3emR0GaexmzvPV6gnsY8ESJ3UsL6hgOevVGv
	bRH9Yfrz7iojOwOSs44LVUnDVSIe3ZoLbK+ar6N5uWEwcNnsVLMjhFqtak9e3FWZwIcDX4QniNu
	YB4LIPqobghysw/p6ixAYUaDsH+OPubKnH4kBxJ2tVPDXHjuVaiQhdg4skS07xMOIK2KGwhnRlM
	/G9WU8AxBWzsrslGTN95Ew6CSD5oBEvhYgCpkx67jsbea5t/GEQj/bJ2hBBj0j/hvZl0rY9KGL1
	TxM/CmdylO0p/GCfLZSj+171PYb5EjFG62ggE8+7nMO9uagkY+qGm+/r1bWj7LNC/+qttQJ4cuw
	MQN2+iw2hd7sRWtwSomj5RO3NtXBPMOQ92
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4480799a91.19.1797260347238;
        Mon, 14 Dec 2026 06:59:07 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4480750a91.19.1797260346641;
        Mon, 14 Dec 2026 06:59:06 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:59:06 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:34 +0800
Subject: [PATCH v6 6/6] arm64: dts: qcom: nord: Add MPAM MSC nodes for the
 L2 caches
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-6-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260237; l=3174;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=nh6GyddSlATafxq4IRZM1X2fNmNER204oAx4kxmBwhw=;
 b=2s0aNqfIYIBR6NlrRSrcoboTSVfHUDJoG1ARoD07FK8I6epBxGRpo7xXoZEKmOPGB290C1J7i
 9+KhyuweLJsDYcrSf3wPB7wUruDZqIcVxyBDrf1Z9YRJj7pM4Q6/Iao
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXxDXleisGU//j
 WIKn/UEoeqo2Kj4CJWL4quhjJzXYOywNmSONJMHn7WMT4+q9opcIL1B+FVjTOlumjBZTtxbw94P
 A+DdeVOIL+w0WG4IuL/euKtcGIPDbQ8Tsur8yU4lUz4r3UpNHjZoPuuoC3v4YjFA+lKpnUpFc+i
 cwoY7smLzPCrFoKktnI1ZyuwzG7vCYBZHZxpBCnV84/RqEwOWpkg4PbhuokXha4LPydQvLGkcMu
 igV1EfxN4ity9Vp0QKLY2shsQmNcvOvFjHIC1906yc9vZxLQeuPzPHcHAnnd0KUf34XVIMVxwY2
 sVFF2U4uIf/pOxwQ1t+YXBIdAoD0FVRq9eGM6CoKX0dFGvGTmuer2F4mAlpVSI2XwHN7OXUOe4n
 gy6jSswssYkOz0F9fkhHvjX+eEOIOXCZpLiWLwHslzV4Wfv1YpKNRj7kjz9x2CVX7SJaJrIpKGh
 bjzMKu+StPz5LxoTiYg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b20043c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=SOWVPGG40zWAznzFnVgA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: IMQMU10SvTt1Rc2I0eFln1sUwABcFgxr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXxzkHjQ7DnxQ4
 1gT5FanJJcC03FjKkcKuM/6EZ46YEq8Fu9lAFynb2CBMdiduckOYvH+5ccGL0oNewQv6l9p1Lkn
 v7Gwkc73/lbaUBTMUsCavdp3iGq+1TY=
X-Proofpoint-GUID: IMQMU10SvTt1Rc2I0eFln1sUwABcFgxr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

Add an MPAM MSC device node for each L2 cache. Each MSC is nested
directly under its L2 cache node so that the cache node is the MSC's
parent device and its CPU affinity is derived from that cache.

The L2 cache nodes are placed directly under the root node rather than
under their CPU nodes, to allow the MSC register region to be mapped:
CPU nodes do not provide an MMIO address space, so an MSC nested under
a CPU-parented cache node cannot be mapped.

Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 72 ++++++++++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..c57edbec4932 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -29,12 +29,6 @@ cpu0: cpu@0 {
 			power-domain-names = "psci", "perf";
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
-
-			l2_0: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu1: cpu@100 {
@@ -101,12 +95,6 @@ cpu6: cpu@10000 {
 			enable-method = "psci";
 			next-level-cache = <&l2_10000>;
 			#cooling-cells = <2>;
-
-			l2_10000: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu7: cpu@10100 {
@@ -173,12 +161,6 @@ cpu12: cpu@20000 {
 			power-domain-names = "psci", "perf";
 			next-level-cache = <&l2_20000>;
 			#cooling-cells = <2>;
-
-			l2_20000: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu13: cpu@20100 {
@@ -348,6 +330,60 @@ domain_ss3: domain-sleep-0 {
 		};
 	};
 
+	l2_0: cache@19870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x19870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x19870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
+	l2_10000: cache@1a870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x1a870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x1a870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
+	l2_20000: cache@1b870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x1b870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x1b870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
 	firmware: firmware {
 		scm {
 			compatible = "qcom,scm-nord",

-- 
2.34.1

