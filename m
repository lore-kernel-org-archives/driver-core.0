Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260290;
	b=BNduuy/WkZ2BlPCMa26Y+nQv1k4hmXhshQomb+q2OuSobNhOTQq1kGYoiG/SoHq1IANb
	 kMdf6ns0YcZxKuphB00aNe0oN/y0YYvkS2XONBKbWnUHZwEmNQldQ8Tx2VSwIDfOTyhpa
	 WhP+IyBtsYj05YiHanbAqBtshZ6+cGM25uvpsa3zZppEjlbHoQ+jH8dXmVwTuZsYM6ZXA
	 pn0sGXhq6f7Jcmb5LRcluvA9X1u4k6+gEawd8dbUtodO0g5AEU69C5gU5+Ko0wvkk21xV
	 eLz/02cu39yEHK82J0s9TaEXSl0ddiUsL+hbdB7Rsb/ZGa66FutU1TA9euSKQu44PlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iDXgdfIqtg1X+1WAWpXJc+Apl90oGBVMj6j3UoM4Hv4=;
	b=mRZQ4LJIxVbrGJ0q4J3niDYju4XCQO1v6HPEtJpEg+dgJJD48/vnWbgrhkG4RHAMlQhM
	 21ixgTGiqaB6TWrw04SrG3Dh9+ddoAJfKQHhAad6lXNHa4DISJ7w89FMEx2ozZ+0w0A4T
	 7PbZ9wfR/SGUoWapJKIudFYTfpWK386S07oRhcxiqkSoU4dNzYEi7wwy+zaFwX1HBo4ez
	 wXs2FgHp7qTgDJdYUawqiVu6sEEfzQdNSVSBfrNHnQ7y+xZsxhIKVs7PcAM70YSSc+jxJ
	 Zj+LcQ5jp27YVrh/WLa+5TaS5GJe04Y31TgAWJqUVoGUxSW0nMHDSDJX5Q1EmBepmEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BkhWKmfY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MGZx3Jz6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00AA606A329
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00AA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BkhWKmfY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MGZx3Jz6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk2oN1530295
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iDXgdfIqtg1X+1WAWpXJc+Apl90oGBVMj6j3UoM4Hv4=; b=BkhWKmfY0FiO7MxV
	sx3kFsJ+gOe7ol7TKH2KR/hc16U0JeornH1XU8pSP60DPIfPR5DbRWxLndDaFDKZ
	vi9DWPqBuXDEswMQZlzsqUlF5oglVJLHbBV8PK3YjsHRL2BFGYJsg6tZ4N8uIj7q
	e+2zEisyZN6JoRU8dRNQbzT7qsMOxu4kp9ZlKcf8pjdT3w08B9lBxDo7/GNNE0FZ
	Aq7WqUk4xTlgZzyB2n2SOGzTe2cUkg8VrT9FvzsLscnj8g26XeBd44nijw/m3sM5
	tpd5FQNJWDp8XWSohZZyDDFYS93B6DhyhQrTXSE8ihDRIS67hCpClqs2I71SdU79
	u/BuDA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8tre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:58:08 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b890462b83so3682170a91.3
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 06:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260288; x=1797865088; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iDXgdfIqtg1X+1WAWpXJc+Apl90oGBVMj6j3UoM4Hv4=;
        b=MGZx3Jz65eEA3tkR/jFTzcHsztb3iWVGJhcHeuW3CIKajqRxUwbt1e4hB4SpuF1Ipd
         lVcojgL4B5j+HzLkrf62gYNAtT48Jp0CSfW4YOwZhy2IQz1gpcMvuBzuJjq+RAA3RqV/
         kdpwNZchEKjlMQLkM4ItKXNKLtehJV4OfirejC0GJjTijb9DBDyl52/itdbBenZrofbA
         KiJ0B8Y8h46cQWRgeW07V/GtU+5wRzShE4mz+R+qdYcqMO9S0J+X9kSvmSy/Ms9IV3bb
         cf2grMPzs0HegJZXtswahC34OaNjTlk4bvIkj45T4z0ZNyb/ZIIQ35QnIMnJQmCeP7uJ
         f9GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260288; x=1797865088;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iDXgdfIqtg1X+1WAWpXJc+Apl90oGBVMj6j3UoM4Hv4=;
        b=oDfWyWvniRWMlcEg2S2R4Es0kk8qtJYf88rTYj/3ikS8rrTpg4dXAzuPK4wxr6jg5u
         9Ts3E3j8mz6+3DDzv33E20b9te2TBegtPIjwhlKGFIOTqE22UljX+zqIWKpTu5Fw7hC6
         4DhUuNysNKjBYAB0o+XkQ7pl187O6q08jrarnxz+/CsbxkKtMCmpmAvMXdrIs54eHwHN
         bU6DQeyTb4rCUhuF0aStU97Fh8HMRFcD4jUV1IMRweFTktcxcehWGVGwh5x3zRtnjwvf
         b1ZuNSwIe5dlXbSSTgKO0016OaMB7ZM8y+9iTQO7WNfQZlSSF2ExGogDxoj/znOgSreF
         uhTQ==
X-Forwarded-Encrypted: i=1; AL+hErGbyeK1IuBUBiSWRShhEgPlHPqxUTpf11jIsiJEZlc4NOxREp7Hs2T4rwxawysyTHWjuV0g6aA2qCm8ag==@lists.linux.dev
X-Gm-Message-State: AB4q+uGj3SlJlpUarmHBXPSOY7kU+5e7950DI+Ezpys64KgUDcUBgOrf
	h6OEB1Aa4IfdulU1JXEq2f1uvcY7B5LltGoLvUxfh7aE2qOuc1Lq7le8HO3IWNDGiFIEDbgNI5w
	D087/AqYjwg+hz2RPL3bGWFWczoKRpcVDn7WyPXVt8XLg9MnXH9UtQNbs/1bm9Mw3Rw==
X-Gm-Gg: AZFdTZdTSo9ER07sV2y08PwaQXD3lHxF4B/wiPybYBIVepa3QfUE/GTQ4XFnJj7SE1Q
	ULDWf0Moj4UFO4YirWER89sZ3/sUy/lVvK+k+6w9dWr8ilI8bFZWa2j1GERF9J2yKCgbSt0V5hY
	+HJT83IV2AehRtb9drfNDarPMwPAeYlW1VhojWPt0YqkkRGR8ZxlaLMmfzmV8mpoGX8MYuUY/nR
	vrrG0bysHBVkQvh593JGEt9h+lPPJv4SLDt3rVnQcUprXPnF+XPEuUAHTo8/DPMjVQUxZwyrQdv
	V2EcH8YC1zJWGwftPUmFix+W1s/IbswoN2j8hPjC5TL5LWtHDMues7+5jpvAlTlli4ZaE2Wq9sv
	aoiYu6/nivf4kl9e/n8luiBI2wnc3gA7x2nsb3yi3/aZfLXAHd5iT4N0L8j2GMIajYJAXOG/1A8
	NbsQAbEfsEck/7TQrTMRU42LizesMLr68X
X-Received: by 2002:a17:90b:4b05:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b8e9fe1dffmr4324807a91.20.1797260287481;
        Mon, 14 Dec 2026 06:58:07 -0800 (PST)
X-Received: by 2002:a17:90b:4b05:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b8e9fe1dffmr4324780a91.20.1797260286960;
        Mon, 14 Dec 2026 06:58:06 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:06 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:31 +0800
Subject: [PATCH v6 3/6] arm_mpam: Add device tree support for MSC probing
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-3-d66399ede171@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260234; l=10039;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=yHkVUtBE6Jx9JI4Yw/+fWFEuZh6xI+wNkWQ4tfKqLh8=;
 b=azrYbDGknfTFio1z96Y/ip3gGVQ0B6TlDnAFNLT7kEwFN5dVKQoV3AMcltO8nzqpJzmtqYuYv
 2Tl2lrBHkCsBSdgezr/9T4cRbKvlZwm4Ne7jsDim9NngAcV3oRynMa5
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXyvPcpZcUE1ru
 Mtsnz2aoch36FFyvLG4cTBkXu6mVrbDJH55r4msEWURpcJL5irtRUI4QiD41uE6qbTP0lateB0s
 0qP8bhT6hnud6YjBBMMkeeicD4P3/Dpw9PYmllSY87hGepRBnkEVYBltUyUb8fSoM0DfBgHHSg5
 gIjWsE4xka25H4pWyN/OebQjcbzo5NB4IG26JmALkclxTxI6YVDW14qy9TryQ6q4MCWZOLa678W
 BSlKKhJRN8O6cdR0f8idf6PubXOWXC29KwCfJG3yLZOazCsb1huwdIINPcCibmrfHAwM/wGvrv1
 6XXfGi3irGpqLh8Xwl1h1dsxQdC2LMzI9jWhMVPOWwmpt+jurZ4ZBiXvigM9H/lLzuuT5G4u5cG
 vM5igr3aqOqLMhIGb2/vjo7f+GHqDHaH3YM/BFJaG/d4SAlr3Vv2i6Hf/uFWO9rYMvpmN+T1oIO
 HzGKL6AKjF+vBTXstvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX5MffqV+m5HHH
 rvVlrCW9f+IzYKKO5HlVtxLz2LdMAZWhFxqTs1H9b5it/6a5/C7CILTbcEJavK3quBPsj9fFuff
 Rhhgrt2uCpEZ5uk5XqPPThZAHu7uWLM=
X-Proofpoint-ORIG-GUID: TBOesTiHE6UIMrnjU3wqemlRP1R2fRuv
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b200400 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2GtnPZCEJbkWJkcmRa4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: TBOesTiHE6UIMrnjU3wqemlRP1R2fRuv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

From: James Morse <james.morse@arm.com>

The MPAM driver currently discovers MSCs only via ACPI. Add a device
tree path so MSCs can be probed on DT-based platforms: parse MSC nodes
from the device tree, compute cache-id and affinity from the cache
nodes and create the RIS entries.

Signed-off-by: James Morse <james.morse@arm.com>
[ Yin Li: drop the ACPI-only stub of mpam_get_cpumask_from_cache_id();
  clear affinity before building it from the device tree, matching the
  ACPI path; use of_node_get() for the cache parent to avoid a refcount
  underflow; use u32 instead of unsigned long for cache-id values and
  compare against ~0U; fix mpam_dt_create_foundling_msc() to iterate MSC
  child nodes, not the cache node itself; drop the arm,mpam-cache
  handling and the child-RIS-node parsing loop, unsupported by
  arm,mpam-msc.yaml ]
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 drivers/resctrl/mpam_devices.c  | 219 ++++++++++++++++++++++++++++++++++++----
 drivers/resctrl/mpam_internal.h |   2 +-
 2 files changed, 203 insertions(+), 18 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d67..bc8d45a3a392 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -22,6 +22,9 @@
 #include <linux/lockdep.h>
 #include <linux/mailbox_client.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/printk.h>
 #include <linux/property.h>
@@ -263,6 +266,140 @@ static void mpam_free_garbage(void)
 	}
 }
 
+/* Called recursively to walk the list of caches from a particular CPU */
+static void __mpam_get_cpumask_from_cache_id(int cpu, struct device_node *cache_node,
+					     u32 cache_id,
+					     u32 cache_level,
+					     cpumask_t *affinity)
+{
+	int err;
+	u32 iter_level;
+	u32 iter_cache_id;
+	struct device_node *iter_node __free(device_node) = of_find_next_cache_node(cache_node);
+
+	if (!iter_node)
+		return;
+
+	err = of_property_read_u32(iter_node, "cache-level", &iter_level);
+	if (err)
+		return;
+
+	/*
+	 * get_cpu_cacheinfo_id() isn't ready until sometime
+	 * during device_initcall(). Use cache_of_calculate_id().
+	 */
+	iter_cache_id = cache_of_calculate_id(iter_node);
+	if (iter_cache_id == ~0U)
+		return;
+
+	if (iter_level == cache_level && iter_cache_id == cache_id)
+		cpumask_set_cpu(cpu, affinity);
+
+	if (iter_level < cache_level)
+		__mpam_get_cpumask_from_cache_id(cpu, iter_node, cache_id,
+						 cache_level, affinity);
+}
+
+/*
+ * The cacheinfo structures are only populated when CPUs are online.
+ * This helper walks the device tree to include offline CPUs too.
+ */
+int mpam_get_cpumask_from_cache_id(u32 cache_id, u32 cache_level,
+				   cpumask_t *affinity)
+{
+	int cpu;
+
+	if (!acpi_disabled)
+		return acpi_pptt_get_cpumask_from_cache_id(cache_id, affinity);
+
+	cpumask_clear(affinity);
+	for_each_possible_cpu(cpu) {
+		struct device_node *cpu_node __free(device_node) = of_get_cpu_node(cpu, NULL);
+		if (!cpu_node) {
+			pr_err("Failed to find cpu%d device node\n", cpu);
+			return -ENOENT;
+		}
+
+		__mpam_get_cpumask_from_cache_id(cpu, cpu_node, cache_id,
+						 cache_level, affinity);
+	}
+
+	return 0;
+}
+
+static int get_cpumask_from_cache(struct device_node *cache,
+				  cpumask_t *affinity)
+{
+	int err;
+	u32 cache_level;
+	u32 cache_id;
+
+	err = of_property_read_u32(cache, "cache-level", &cache_level);
+	if (err) {
+		pr_err("Failed to read cache-level from cache node\n");
+		return -ENOENT;
+	}
+
+	cache_id = cache_of_calculate_id(cache);
+	if (cache_id == ~0U) {
+		pr_err("Failed to calculate cache-id from cache node\n");
+		return -ENOENT;
+	}
+
+	return mpam_get_cpumask_from_cache_id(cache_id, cache_level, affinity);
+}
+
+static int mpam_dt_count_msc(void)
+{
+	int count = 0;
+	struct device_node *np;
+
+	for_each_compatible_node(np, NULL, "arm,mpam-msc") {
+		if (of_device_is_available(np))
+			count++;
+	}
+
+	return count;
+}
+
+static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
+				  u8 ris_idx)
+{
+	int err = 0;
+	u32 level = 0;
+	u32 cache_id;
+	struct device *dev = &msc->pdev->dev;
+	struct device_node *cache __free(device_node) = NULL;
+	struct device_node *parent __free(device_node) = of_get_parent(np);
+
+	if (of_device_is_compatible(parent, "cache")) {
+		cache = of_node_get(parent);
+	} else {
+		/* For now, only caches are supported */
+		cache = NULL;
+		return err;
+	}
+
+	err = of_property_read_u32(cache, "cache-level", &level);
+	if (err) {
+		dev_err_once(dev, "Failed to read cache-level\n");
+		return err;
+	}
+
+	cache_id = cache_of_calculate_id(cache);
+	if (cache_id == ~0U) {
+		dev_err_once(dev, "Failed to calculate cache-id\n");
+		return -ENOENT;
+	}
+
+	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
+}
+
+static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
+{
+	return mpam_dt_parse_resource(msc, msc->pdev->dev.of_node, 0);
+}
+
 /*
  * Once mpam is enabled, new requestors cannot further reduce the available
  * partid. Assert that the size is fixed, and new requestors will be turned
@@ -629,16 +766,6 @@ mpam_vmsc_find(struct mpam_component *comp, struct mpam_msc *msc)
 	return mpam_vmsc_alloc(comp, msc);
 }
 
-/*
- * The cacheinfo structures are only populated when CPUs are online.
- * This helper walks the acpi tables to include offline CPUs too.
- */
-int mpam_get_cpumask_from_cache_id(unsigned long cache_id, u32 cache_level,
-				   cpumask_t *affinity)
-{
-	return acpi_pptt_get_cpumask_from_cache_id(cache_id, affinity);
-}
-
 /*
  * cpumask_of_node() only knows about online CPUs. This can't tell us whether
  * a class is represented on all possible CPUs.
@@ -2392,15 +2519,34 @@ static int mpam_msc_setup_error_irq(struct mpam_msc *msc)
  */
 static void update_msc_accessibility(struct mpam_msc *msc)
 {
+	struct device *dev = &msc->pdev->dev;
+	struct device_node *parent;
 	u32 affinity_id;
 	int err;
 
-	err = device_property_read_u32(&msc->pdev->dev, "cpu_affinity",
-				       &affinity_id);
-	if (err)
+	if (!acpi_disabled) {
+		err = device_property_read_u32(&msc->pdev->dev, "cpu_affinity",
+					       &affinity_id);
+		if (err)
+			cpumask_copy(&msc->accessibility, cpu_possible_mask);
+		else
+			acpi_pptt_get_cpus_from_container(affinity_id,
+							  &msc->accessibility);
+
+		return;
+	}
+
+	/* Where an MSC can be accessed from depends on the path to of_node. */
+	parent = of_get_parent(msc->pdev->dev.of_node);
+	if (parent == of_root) {
 		cpumask_copy(&msc->accessibility, cpu_possible_mask);
-	else
-		acpi_pptt_get_cpus_from_container(affinity_id, &msc->accessibility);
+	} else {
+		if (of_device_is_compatible(parent, "cache"))
+			get_cpumask_from_cache(parent, &msc->accessibility);
+		else
+			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
+	}
+	of_node_put(parent);
 }
 
 /*
@@ -2561,7 +2707,10 @@ static int mpam_msc_drv_probe(struct platform_device *pdev)
 		return PTR_ERR(msc);
 
 	/* Create RIS entries described by firmware */
-	err = acpi_mpam_parse_resources(msc, plat_data);
+	if (!acpi_disabled)
+		err = acpi_mpam_parse_resources(msc, plat_data);
+	else
+		err = mpam_dt_parse_resources(msc, plat_data);
 	if (err) {
 		mpam_msc_drv_remove(pdev);
 		return err;
@@ -2574,15 +2723,45 @@ static int mpam_msc_drv_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct of_device_id mpam_of_match[] = {
+	{ .compatible = "arm,mpam-msc", },
+	{},
+};
+MODULE_DEVICE_TABLE(of, mpam_of_match);
+
 static struct platform_driver mpam_msc_driver = {
 	.driver = {
 		.name = "mpam_msc",
 		.suppress_bind_attrs = true,
+		.of_match_table = of_match_ptr(mpam_of_match),
 	},
 	.probe = mpam_msc_drv_probe,
 	.remove = mpam_msc_drv_remove,
 };
 
+/*
+ * MSCs that are declared by the firmware as being part of a cache may not
+ * be created automatically as platform devices, since there is no
+ * dedicated cache driver.
+ *
+ * Deal with theo MSCs here.
+ */
+static void mpam_dt_create_foundling_msc(void)
+{
+	for_each_compatible_node_scoped(cache, NULL, "cache") {
+		for_each_child_of_node_scoped(cache, child) {
+			if (!of_match_node(mpam_of_match, child))
+				continue;
+			if (!of_device_is_available(child))
+				continue;
+			if (of_node_check_flag(child, OF_POPULATED))
+				continue;
+			if (!of_platform_device_create(child, NULL, NULL))
+				pr_err("Failed to create MSC device for %pOF\n", child);
+		}
+	}
+}
+
 /* Any of these features mean the BWA_WD field is valid. */
 static bool mpam_has_bwa_wd_feature(struct mpam_props *props)
 {
@@ -3455,12 +3634,18 @@ static int __init mpam_msc_driver_init(void)
 
 	init_srcu_struct(&mpam_srcu);
 
-	fw_num_msc = acpi_mpam_count_msc();
+	if (!acpi_disabled)
+		fw_num_msc = acpi_mpam_count_msc();
+	else
+		fw_num_msc = mpam_dt_count_msc();
 	if (fw_num_msc <= 0) {
 		pr_err("No MSC devices found in firmware\n");
 		return -EINVAL;
 	}
 
+	if (acpi_disabled)
+		mpam_dt_create_foundling_msc();
+
 	return platform_driver_register(&mpam_msc_driver);
 }
 
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1f86cc158100..cd122f308eab 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -519,7 +519,7 @@ int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
 void mpam_msmon_reset_mbwu(struct mpam_component *comp, struct mon_cfg *ctx);
 
-int mpam_get_cpumask_from_cache_id(unsigned long cache_id, u32 cache_level,
+int mpam_get_cpumask_from_cache_id(u32 cache_id, u32 cache_level,
 				   cpumask_t *affinity);
 
 #ifdef CONFIG_RESCTRL_FS

-- 
2.34.1

