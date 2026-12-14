Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245086;
	b=0vd0pAq+NeF/Z6AVcF5YrD0CPly9LE9lMrLUT716twW1n2eLDKoKtaywIP/IyvM5OE2n
	 J7miIte22hMakwVvRSHhiFRBsxHoY9/S5UH7kyiHj2PP53kR6yxqptzEhkG5vZhlQe2Ap
	 ttU0joM3iG3KfG4b9rgwGB60Oy7kH+P4G3Ydwt2gIfQvOgBOCE6WWpVJLCO5qh0lrl1a9
	 ssOCeQMiBKutI332WEtQhO4kes3DFCtGdtbxbKIqO0wlC7QD/YQuOhw2f0pwnODFctP8w
	 0qVd1/pJJFXu9azkMG6/KbwMH04qU1dt2i3J9K9yWFDi/B9H4grUd7DjBenNKImlyKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245086;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JeJJjtRPH+NQ4sE4I7iWVt1IsmCgDVDbhO0QIjoWf9E=;
	b=UrNRz6za3yg7N1fiDEI2EtATy/V1/LBP1kR0TFS1e/6qgwlQLC5ALDvL0XAq421/zpxV
	 Blexdyiy5CAP2ZVALfuPyhcSCktxnDukAgUEp2Tl2BVSv616BgrcDytSE26BlBeQ+N8bF
	 J1hOf1I0E2eh9DeBri2EP/y8HuI1xNLWSbx6zRTxd4WW39hXZstX2DlijIZGRsHrgzvJc
	 svIYZvPTPt21rKi6t9USnTqB6lS8M1Ue7gVOn1xVQfNwJFQDLVPqd+mBGdQxwad3XAPgq
	 dOlFUXAsG4dpNKsW6o04pO/7JfszVhZngvmBepAROS7/uXpR91fKWNKrJWC0DZ9ghuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pkM0Cyui;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B421606A339
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 10:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B421606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pkM0Cyui
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7URgB900898;
	Mon, 14 Dec 2026 10:44:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JeJJjtRPH+NQ4sE4I
	7iWVt1IsmCgDVDbhO0QIjoWf9E=; b=pkM0CyuiXo7Bnla2Kl1f+9DMAyjMLZN7d
	IdxyXopFg3WhAJoIVmKIACqpqQmJqiGwKA8gpydtKoIZPzMWxyIXpS/9LAeMWzQW
	lqBkK6BxZc4qz+7h5nP3b+dx5PNZKlQuBt6QpO1a3NW2070svICQLn4tpfKjoyxR
	xwwSeLc69b5MU2m7hmPpKSFYw33jVgDjGKn/kdjuuAJnZY5gYCK+Z6Wawfcm94GD
	M/RFq/dJedhY1oI9RlqNzCoX8GyRGp+US2zVRNSTX/JG8yKewpODefBWjhsqio5t
	G6hLQX2VMn+zE/BxzVyw+TFizvi/upSdeZnD8YSzSyS4kTcPlNw5Q==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw0rby-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:34 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YHic569219;
	Mon, 14 Dec 2026 10:44:33 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9yc9vu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:33 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAiV4W28246636
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:44:31 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 995B458059;
	Mon, 14 Dec 2026 10:44:31 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 447905804B;
	Mon, 14 Dec 2026 10:44:21 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.28.127])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:44:20 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com,
        srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com,
        ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org,
        mattst88@gmail.com, venkat88@linux.ibm.com, samir@linux.ibm.com
Subject: [PATCH v4 2/9] cacheinfo: Support unified caches described by d-cache properties
Date: Mon, 14 Dec 2026 16:13:46 +0530
Message-ID: <20261214104354.200832-3-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fc892 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=t_fYOQ62Ex-2Ni1ZEtoA:9
X-Proofpoint-ORIG-GUID: PCbtVu80GvYcOzA55io5xQNlZ7jwghqJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX9Ozre5b8j3BO
 ftAbS6DS5xiDPnL+CXmrWsmKZL0JRe62urO57OMMuVm9elHg9YyGVTIInveDSA66kfwsRiQrHv4
 Czd4PRNKRfgNbiFrzROQGRqEzJgCIio=
X-Proofpoint-GUID: eMr6ToUdtyZ3iqooAfz_4F1fYDrmIMGk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX5BPLr17B34PA
 ahnDXS1UEsy6ObE6cjN4eyu40DCa4rmjuDxwKyeZYut+RFRqOmeUaKBfyikma3uJ2wiKua3kBaY
 n63G2l1m84evbzqlMsZso0qp5Tc8kxCuAp0U3s5rldZAxqCcKGyJtywjfuAJJbVBPHaz1cs7rwp
 hkMhg66aK4Fj6AJGNrxgcULfP6p0eAqE4esSPYlwkxG3/9pb/vcI36BJu/QxTgPOqCqZD6JWVyr
 3sCNt4BKuis4rj88kjowCuSBEzP14W7sDCmV42Mfsflp0l9vg8OHbkm6v0r30TFKupDJ9DZEP3Z
 G2MSTPS+3lXUhVKlechVgtdsBkU3IR01d6uNDCiHAU+VWLQjAwl5J5rIjQG7prNslKCj1Asw4Gi
 eHryCLGgQv24EVuYA0+j1A+T9ymCXyC917rzoc+fDt0Pfv9drojwWC8D/b+OteTYRWcJqsRUQC9
 lV1dU3SIGyy/Sv5V+Lg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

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

