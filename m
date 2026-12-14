Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260308;
	b=4P918Kzo0UQaKAK8Kzh6MkRGbxlq4XmccCZVOeUQKMAvIa0iwB8o4mXS6JT/l5CwfsqK
	 wivs5icjHjEN5H6kSNksz3UeiU8bKAgPiIIwEKBz6aVw3bt0g94kAizUOJltQ1R6glYCw
	 6a0SLAwlIUUbBQAiAL2vALl0gHrCaBs4mdtgBuQTYQF1mzPh8Nx391XKhXZX1GtyQlfdH
	 63Dy9cZzbp286FNMep3RR5yDpHbRGGoEBz5/1C3Vrlse4vcZgTx6qpplE43dwc+m+xH+z
	 qEdj+IcRMh1Vyg2GzUc7gx/72cJijWlAS4D66K4EozFW7woXuJtJOzr3I7A3LUEqeEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
	b=N9mPKeU+B8LScwgsKg7ztfqTYEfrMY2R1ssRurmMECWWjZYCabKUZ1S3O2efW33QBIB3
	 JBxS7kl4dROYa2FzTO4uIdwzKGgjO/dj7Xi2zWdGHd4/qoGQ/klL5wZLKcpJsfZXm2QEt
	 hOFeh58XIySEtPJaOz3nPub31gSM1rgKzcjx0oZzrnjhhN4DRaHUVHAq9eJ5p4D9v7mis
	 RyPdLzrXa8ykicc5SWZbVkf8aTI4NLMHDhdMq3C5MC2T02yCaPhSeUhetRaksc+q5YN/b
	 BY/tHagxF92TRRI9JVN68FtPS2jSVEU9JElrrHqxcBM6WIyYr0omNAZii6xMCNd6ibg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYvlPlF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A/kQTQft";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8AF606A32D
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D8AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYvlPlF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A/kQTQft
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjwxb1132247
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:58:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=; b=XYYvlPlFmwMXW3yL
	8CtCfQ0E45OTe6duaKEAqHaT7Ymak4GyLQjlzIPK5OyrXJHM9utzl0hpyVMGlMcI
	IRqDn432qt7HRZG1N4IF+xZUxdTwjf8OsCMEkZjnxoqZlCXGIXFTQT+yQp9oUU/6
	r01vMYsG/8nstphAoTl6L5XI+9ywxfGpmGZnIzwLjFeYV9/DojnJ/KJxW6tXEltO
	6d9iShfUExIBVCLrFUIxlqIDUdzAAZO+uomInZqorK/Nfq2k/4IBE4LhjxV7iiC3
	TW/prZ3OalH109Fde4DtCFzqn+1K+5l/8axAhu3rQqfdEqCYONLWyCuJ48JLdjsQ
	Z2hang==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphcw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:58:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2575061a91.0
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 06:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260305; x=1797865105; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
        b=A/kQTQftwx39zuq/cuHSZFd72hZztEUYPrrKUycJhrhZm4hp9pGyDRGkIpH3cg7Kt7
         LHGJT0z4svt7dzuvPHkwix9UohHbdsLTSNvXT1Iwo2QifJf6yX/pfcSCCKLC3p8A+xth
         YxYJtTrmrQBHNTSwYmkn94z62HPrrWCWH3ZAS0XD5XA1z7QSQ6mfzPlYT4ZBvSKH05IR
         GevRymu03PykCla5ErK4jdVwI7iPJ+fdLEepJ0nwBFh+7Vnd/miC9SeJ3NgPRtZ16aqh
         d6RotamCTNkvrEPXOmNS/TAA5vnwALK1FnUg7YCDDKYrh0lC90eQJzRd/YPi40Q7whw5
         u6ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260305; x=1797865105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
        b=ZohfbhaOD94MFT+x5NIcFpCuH6EBbFnc51j0CL17ISV2uveYkYrPsQuVfw8fPlgafi
         zip5r7iqpWjM0wGKyzffUhR0tKn2/BJt3lF3W89D1dPAtgPB8LpXyAxLA2lI8fSvJWKd
         stUdAQLrFfPawes2GQOFOcXEqhC2nIPzNUhMzAHkI6C5nQZfK52jlHrcTKprMWvEG/GL
         N7Q951XE0FdB2+zpSgcbjTTvO7KjxGsWlex9+QjBBezoIoqNqUlPUFi3eoIMHmJYuZTC
         V6r+ktVPt47Kt/7RHpU8IarX9r6YfrQaoeW+RgHUeUiglktyjYNckwELruw+g3rdjdsz
         rZrA==
X-Forwarded-Encrypted: i=1; AL+hErFQ8OO9OYSyvly3H6wGXdBNXiOu/paQ03jc8+lw9oSrTEGWrhbQGr9Jy2q7pOHSfEH75Ic7FyewTAtT4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHGpwMVskRGtCW84XHjHxA1tLPwqgDs6pwfzOcQpIzD16bQj/ql
	JUsPXfTPpMvam3XbhMjvjCBcIMrjZxrYimSUIbp+4cOm9KHKBT0WPVUSEhLUCG38DelXdkxj486
	skvBeEHuOCjBJNj/S1xWOahKkhl3HzlKG7Y00/w2qY54uE80uxosf1N00jWFibsx5Xw==
X-Gm-Gg: AZFdTZfL14hZCiY/s0egZSdfsj+zt0b7+iiWbL/zuDjgMdEgYLsUUkTXZwrOJ59VDEE
	kkJJLO5cyjUJUBAoCSNxOd1fqdWoC7Tpvh57fz0yW8r6gsnoLWYmgZMWQ8uP3JtiajM9u1PBmlB
	fMA4vQdoW4xXnlzwLvtvAcej4h3PUzHnv7py7TRwcU3r8ugEgm7Sy0sEmFQ5vW2vLIIYem7uIT7
	NveCu/OkYuK2VdKm2MALnykOtQ4O2oh8i31+jHfeYnFtAowsJcfq2ZUNwY2LcJQAspPMfv6kFM1
	gehJYLUegG3mvG7RGocSWgGX3DKTtqojvec+NsCARV424Mp14r6UEihDjBN6hw4PXG7TOeOJnwO
	cM5REQASCjMX2T9Zuvqm127B/tbLODhqAmJYycyWwrunfKfQmbAzh2GwOAUqxPf9DbhjbMu9n/t
	eyj3kAunQgdEYi/bWwT06SXnTpvs/5LXp5
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr5125092a91.56.1797260304935;
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr5125069a91.56.1797260304383;
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:32 +0800
Subject: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260235; l=3525;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=lfaFaZ1ZmuoCYCoJBITcs6RxBoQBGwuWNk59RPV/34w=;
 b=DXd/9BbqGwUbf5nsXhsRSRiLdoY7phl7BRltjsy+pJfba7er5Qem6kY7ydnjfw3LZoseFF5aM
 sub/lri/h01AdJUvUlKrvUAE64ox5F6aikPw+ci4wLCQPSyKwyisQxz
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX1TSwzWdYdEi7
 wGAfPBlYwomzVJ8D8m1C9k2KxdZEYrvUXLnbl3tk/IMaHVWnOvEx0j4WaIpkeBf/aPsiiMno9b3
 uKJOrc47LX9JGyU3YmzbPW5ON4ZMfh1U7G3kB7KA8c3LfY6xVhkKy3/AL8KPX9TKLJ3SWDnCGaY
 lCu5Zb9QmJjuBQs/Q3Qs++oGhoYg/L0mOn3a1UbIGdmyeBxjz6HZApOCG2RefmYB+knInlZvoee
 2laxYcgxlJmb5FfpfKQVEYEznME0ibYu9nqtkD9vJcM80Ao2Dm7GPpStDBNaHHLL+NCoslkL8sy
 bh9yFepkitrSe1CDjLcmXPyHOveA/lcINXkN8t2O43+Np6JCQbAyimbwLHiBoTUirr5z/8/7A8f
 5voAqMtEG9joGYe5HBALdFQdVy2f+JAojE6LQXMArf45Gmw9BDFr3NNGx08CtakTuYAoSWYXzL9
 CKQYFtOMZhaPz2o4L7Q==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b200411 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=YM9RNYZJZtWq5EK5GGEA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: ZJcuPImyw8aRF2BB44Cm3s4pJ-FH7SFZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8wxZfJlRtp1d
 5uieCvUMQ3XJk1QmMSRYtUUekoQFCGIYlWF8zwYv1GoVHtcPSTxpIvnJP98/m4IZ06R9B1sJ8bl
 4+Y4gxokkZ9uLOCvlWD1Gy3oVwqyG6k=
X-Proofpoint-GUID: ZJcuPImyw8aRF2BB44Cm3s4pJ-FH7SFZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

From: Shanker Donthineni <sdonthineni@nvidia.com>

The MPAM DT path only handles cache MSCs. Memory-controller MSCs
cannot be probed yet.

Add support to discover memory-controller MSCs from the device tree:
derive the component id from the NUMA node and create a 'memory' class
RIS, and treat a memory parent as accessible from all CPUs.

Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
[ morse: split out of a bigger patch, added affinity piece ]
Signed-off-by: James Morse <james.morse@arm.com>
[ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
  for component_id and compare against ~0U; drop the arm,mpam-memory
  handling (a phandle to an external memory node), unsupported by
  arm,mpam-msc.yaml ]
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
Tested-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bc8d45a3a392..51cb7e691e1a 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
 				  u8 ris_idx)
 {
 	int err = 0;
-	u32 level = 0;
-	u32 cache_id;
+	u32 class_id = 0;
+	u32 component_id = 0;
 	struct device *dev = &msc->pdev->dev;
+	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
 	struct device_node *cache __free(device_node) = NULL;
 	struct device_node *parent __free(device_node) = of_get_parent(np);
 
 	if (of_device_is_compatible(parent, "cache")) {
 		cache = of_node_get(parent);
+		type = MPAM_CLASS_CACHE;
+	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
+		type = MPAM_CLASS_MEMORY;
 	} else {
-		/* For now, only caches are supported */
-		cache = NULL;
-		return err;
-	}
-
-	err = of_property_read_u32(cache, "cache-level", &level);
-	if (err) {
-		dev_err_once(dev, "Failed to read cache-level\n");
+		/*
+		 * For now, only caches and memory controllers are
+		 * supported.
+		 */
 		return err;
 	}
 
-	cache_id = cache_of_calculate_id(cache);
-	if (cache_id == ~0U) {
-		dev_err_once(dev, "Failed to calculate cache-id\n");
-		return -ENOENT;
+	/* Determine the class and component ids, based on type. */
+	if (type == MPAM_CLASS_CACHE) {
+		err = of_property_read_u32(cache, "cache-level", &class_id);
+		if (err) {
+			dev_err_once(dev, "Failed to read cache-level\n");
+			return err;
+		}
+		component_id = cache_of_calculate_id(cache);
+		if (component_id == ~0U) {
+			dev_err_once(dev, "Failed to calculate cache-id\n");
+			return -ENOENT;
+		}
+	} else if (type == MPAM_CLASS_MEMORY) {
+		err = of_node_to_nid(np);
+		component_id = (err == NUMA_NO_NODE) ? 0 : err;
+		class_id = MPAM_CLASS_ID_DEFAULT;
 	}
 
-	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
+	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
 }
 
 static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
@@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
 	} else {
 		if (of_device_is_compatible(parent, "cache"))
 			get_cpumask_from_cache(parent, &msc->accessibility);
+		else if (of_device_is_compatible(parent, "memory"))
+			cpumask_copy(&msc->accessibility, cpu_possible_mask);
 		else
 			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
 	}

-- 
2.34.1

