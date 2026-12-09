Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825794;
	b=Zr827ra8rbtnL1oc8mdTyLI3leaR65YWcd88szb2togXQNpKb88TVrcJHuWij8gBY+2v
	 wNE7ibpMF2HbO4WTXdaZr8yO/B4ojBaGdvasRNV8pyLW+W74y42lP+91orKeQSyYGU0M6
	 cXkxussyTPCx9Ns08zuejmwdhhrNX6py606IJ8HS77qfs94BpW+kpJSszh+1hBBMGXmd3
	 2zuNBiRP8tO+nvxzoM8P8T42Xq+OX4cn8qNEMmPUPQ5Kh7zYa+vys2LGR8PN7SvQI29ql
	 GP4Xkdy6nmW4mCkUIIimXyGb2H6uh/B34MovHmSOxvWhEIMje4qHeP6evvWKEjwaeZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Diwdx6CDnC3OOPcUHwR5e6SKfdhsVzMUKkyAH6eKz3M=;
	b=eBaM2qpdO4H+QPOIX4zfufd4BFEn7cAUAPCZZlxUB8d7sq6K9qTLSTvWRJnhqm34smXf
	 rxqJEPsy8DElvawuvgwhJeJdEmD6CUGaSK4HUCghVd4KSlr3X+p73CKIGRfAToGDLyHfC
	 fJOGAyqB/bk9VI/6gpMriKd/0X4ZJsLtfWmkXnBdyrovu4WqegBKU8ZEfn+sNkrlsPTH3
	 Wpl97KhifKtwmt2tq7UK0i6MxbNku3HrMN0rhZjrX1+I7H7IzsBM5L433t7opvjxZrcg4
	 TwEoxfTLebmb+dSoAxf/VDozPh/hBvB+IltlfcdMHkB56Ohc2hVlOMWEYZqHHS83p+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O4eTPcfN;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51966606A31D
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 14:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51966606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O4eTPcfN
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUBAu3645453;
	Wed, 9 Dec 2026 14:16:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Diwdx6CDnC3OOPcUH
	wR5e6SKfdhsVzMUKkyAH6eKz3M=; b=O4eTPcfN+EnaMU/9VbLT58vEvAgiprqgw
	zc8yGM0yaJ/hTspOk3TJp5tbystZnlq5d7yIl0ErbKY54VezZVLiaODE32FUeETD
	npReNVz2ZrMFj+fGNLd4P1Z5BQyUiP97I3vZjCPqGIoSOcRbaqLRVgJeIqrOcLT4
	uPwM5tbbbvX2HJQTzLSX4lhLn90PdW1oyyZ3nFRmZJhNkjN5tyOKCjzzz/GVau8C
	m8L8HU3Yj30V3nZqUey7W3gxhGvcIa/bBRNg23BJ55Vq2K6aWUDikWLfCbXuCDUe
	ECf8i2/N4L8chr4qy51ewz8kO/qoV+oS31HVTi7T71jbRixSiAvEA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43c35f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:16:17 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYEKo1284958;
	Wed, 9 Dec 2026 14:16:17 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjn7hj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:16:17 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9EGG3e31588922
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:16:16 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3A5F458065;
	Wed,  9 Dec 2026 14:16:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 22C5158052;
	Wed,  9 Dec 2026 14:16:09 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.27.209])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:16:08 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com,
        srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com,
        ritesh.list@gmail.com
Subject: [PATCH v3 2/6] cacheinfo: Support unified caches described by d-cache properties
Date: Wed,  9 Dec 2026 19:45:40 +0530
Message-ID: <20261209141544.388107-3-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209141544.388107-1-sshegde@linux.ibm.com>
References: <20261209141544.388107-1-sshegde@linux.ibm.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX/C/vrwXaGJvi
 z/+SVRrFzL/uFqua3+CFHVZmmE5gfAdw3Ld4gyhEWsCbPZva5d84z2LVvbh6CyNwJ3nbVeW2H26
 4XSwpP7KmtHZO4kowiqOAlcAHwTOkQckvO9HJLLJamQTxd/muXRF5lBFEzb0xBNuw1ZbyCSHomY
 lYzl+CkBYZeIwUVKBnsR8Qbc7F1rSlJYs8/XkFiXbPXKVWa5n1TQKOz5lbLf+jxhbLDgHR87ZR9
 wEN4bOOuKoQ8MTFP7j90ML3fj0c5St4Zen8IkWyBpVYXy4OU8sQ31r480GT8ZkQQPlUSw3/l7Am
 nSzFPXidQuCUksBEseA/n4zwNQ61T/UyAIMX5PAn78cuRrLtyssk2e8JZAvGoTs16KkJWeiuav2
 LMddSDE31XYP+TAH7ba0TpcC/n4GKrtnqpV9SNPy/MUDc/jon89zHcb0jBjWowLq7FHOB7XMQj0
 1G6HWQALY8zMR1U7ZnA==
X-Proofpoint-GUID: L9s-xMZAObKXAbebULQgdKrJ0u90DXoi
X-Proofpoint-ORIG-GUID: CXzhnp0KGdWhEfWJqLien_0_91GwNUbR
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1962b2 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=t_fYOQ62Ex-2Ni1ZEtoA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX0g+fyDAuCuso
 IbRIuOC6Klw/KHfjWUTuci3gbBJjKoTZdKDQ7Xts3UGDEF+L6YyDOmxQ1Kqe0pGQu6La0vCwWa2
 3WCPNvTn8i6Ks5+UzIyYTppD6j7fV+E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090052

PowerPC device trees commonly describe a unified cache using d-cache-*
properties.

For example, Power11 L2 and L3 cache nodes have cache-unified together
with properties such as:

  d-cache-size
  d-cache-line-size
  d-cache-sets

They do not provide the corresponding cache-size, cache-line-size and
cache-sets properties expected by generic cacheinfo for a unified cache.

When a unified cache node does not contain cache-size but contains
d-cache-size, select the data-cache property set. This only changes which
device-tree properties are read. The cache leaf remains
CACHE_TYPE_UNIFIED.

Assisted-by: LLM
Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
A Subsequent optimization if the series is in an acceptable shape.

Cache the idx first and then use it in cache_size, cache_get_line_size
and cache_nr_sets.

 drivers/base/cacheinfo.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index 10a9bbce899e..4a23377e9312 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -148,11 +148,21 @@ static const struct cache_type_info cache_type_info[] = {
 	},
 };
 
-static inline int get_cacheinfo_idx(enum cache_type type)
+static inline int get_cacheinfo_idx(enum cache_type type, struct device_node *np)
 {
-	if (type == CACHE_TYPE_UNIFIED)
-		return 0;
-	return type;
+	if (type != CACHE_TYPE_UNIFIED)
+		return type;
+
+	/*
+	 * Some device-tree bindings describe unified caches using
+	 * d-cache-* properties. Select the data-cache property set
+	 * without changing the cache leaf type.
+	 */
+	if (!of_property_present(np, "cache-size") &&
+	    of_property_present(np, "d-cache-size"))
+		return CACHE_TYPE_DATA;
+
+	return 0;
 }
 
 static void cache_size(struct cacheinfo *this_leaf, struct device_node *np)
@@ -160,7 +170,7 @@ static void cache_size(struct cacheinfo *this_leaf, struct device_node *np)
 	const char *propname;
 	int ct_idx;
 
-	ct_idx = get_cacheinfo_idx(this_leaf->type);
+	ct_idx = get_cacheinfo_idx(this_leaf->type, np);
 	propname = cache_type_info[ct_idx].size_prop;
 
 	of_property_read_u32(np, propname, &this_leaf->size);
@@ -172,7 +182,7 @@ static void cache_get_line_size(struct cacheinfo *this_leaf,
 {
 	int i, lim, ct_idx;
 
-	ct_idx = get_cacheinfo_idx(this_leaf->type);
+	ct_idx = get_cacheinfo_idx(this_leaf->type, np);
 	lim = ARRAY_SIZE(cache_type_info[ct_idx].line_size_props);
 
 	for (i = 0; i < lim; i++) {
@@ -194,7 +204,7 @@ static void cache_nr_sets(struct cacheinfo *this_leaf, struct device_node *np)
 	const char *propname;
 	int ct_idx;
 
-	ct_idx = get_cacheinfo_idx(this_leaf->type);
+	ct_idx = get_cacheinfo_idx(this_leaf->type, np);
 	propname = cache_type_info[ct_idx].nr_sets_prop;
 
 	of_property_read_u32(np, propname, &this_leaf->number_of_sets);
-- 
2.52.0

