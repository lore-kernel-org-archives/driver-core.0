Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245119;
	b=CE7eBuhr4VRlQa4liGc3CxgdS+zX10XXmIzlonCJMsW3oG6B0ItMupKGNxPo1mTZ5TDL
	 i0i/21Rl1c9RelONu63ymqilf6IzldCvFlD7ebvONB8fqscJFjI6hOFXr1KEFjJcWOXma
	 /+tLThZXMQicpZEAS8LoT622D1G6F+6er99KAweeGOLldI+zKCiMDQS3e8PPgybpcH6ln
	 qQ6CXf9dPgjmwo8BTVLvzC7ArG8/08saEaxoWcHJGx4nI+1GQG8l7+O2mCsnP95hm7493
	 bKJtxFTH0Gdfp1XZmwIYQcPkUaGLRpqSTQQsiaNTW8/rtk7df3FS37yUi0C7PQ6Ye9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dPMrfPXpffEwNY7CJz1Q9bcyGg9MC8sv3Or2KdCfMyY=;
	b=L0OfMLxzj9PdpMOa+4ohr9+dhgU2ARH6Ee/eASehvNY6fU2KShC9m+d/t8NfdaAXE1mx
	 T4/SW9DuIthGakpze/HqhtP/y5G2cQ2t5y8ip1Zgy8APTuwx1PsGYBvHQBOKlC7/fSqCm
	 aNbhX5e8U7pvWv9q97D3G83hgk3uQWHZoxx+lAZHm30dlFt9gzTI3wLAFqcbeYekTiKxq
	 8Kn9LNjTqnp4vb5vh7j6/V48OV+Xnaw5/wAftfebMqzXFvzE+7IRXY0o6ufyqVQwamNqM
	 oTA6tUd66Jm0WtU0AUe6qq/QJWfiCSSF75yV2GAymJDhL/ET8SmXYicXtmZjRszjsGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LcymY5uj;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC23606A32E
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 10:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC23606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LcymY5uj
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VCox3859669;
	Mon, 14 Dec 2026 10:44:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dPMrfPXpffEwNY7CJ
	z1Q9bcyGg9MC8sv3Or2KdCfMyY=; b=LcymY5ujR+EE2qYEGMZredolFGxfyQk16
	hHbORp2Wi2lhRhopiYjCJh96+QJbJF/UteT4rNLaITy+98UiEwoC4fFzE2MFepHx
	p3nim+I13QJDosFVb027onLFcLPkOpoDoEFx3XKAnBszxDwjO9Ljjtb4ivL1CGxB
	K3Veq5qzeE0KfYqVldA8DmvGnmrj8icJf7notUAdGlfgB3l6PescmD+4ujp/AjLw
	XUG6/2umtO4ZpygF/jLGdMOMhlLZu44xLWEzvbHxeT2sdvXelvnJ8/dzthhKAg4g
	DkgnwwuPDfxOM6s4AuxLRiWLsLCktWeMMEcMunvk8fh16jnMow/CA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfgb58-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:56 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YHh81671498;
	Mon, 14 Dec 2026 10:44:55 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3gvf4m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:55 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAis9A29426386
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:44:54 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 025F358067;
	Mon, 14 Dec 2026 10:44:54 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9369A5804B;
	Mon, 14 Dec 2026 10:44:43 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.28.127])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:44:43 +0000 (GMT)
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
Subject: [PATCH v4 4/9] cacheinfo: Support higher level split caches
Date: Mon, 14 Dec 2026 16:13:48 +0530
Message-ID: <20261214104354.200832-5-sshegde@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: IOf76t60YD7SNmAjnoKRcTqpln4shNLE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX/5/+JINWlo6n
 ZMQuR41eBIHopnimrRsSxLdXw4+2Ne6w5RI74YyKDWxzMVNipHyuz7ROnB3oVKG4buqRNPF0QWI
 P+p5Yplg48hoe3KKW7iQ7ZZ5k9gLAZg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXzS4jZGja/vOD
 9ra0s5rTn5zXeQ862zH09IxgFIkQwTi47qyjzyg3NNR6lu+00nkY7H6igtUdTCOhw9qJKjkue/d
 ANFlTtKWLOdTCZ19bnPeEpB5denrLX4WNSzZGgVj/4fkKqyhSVGoKxQwJNVLlwJ4La3FHHsavhP
 ix65yMU5TsumM8eFmN7J/HICvBzABmeUpR1YVjaAzThsneAso9xU/t42G3mni7gU6ddn9IbeTlW
 An7kPIWcNEEwJVYUU9DqTHaqKefPkLPt3uTCAyLHL4mSMcKHn5zV7Frj+Oqo3d42N3GN/+78dzA
 fbiy/MoYuu5+9+eflEitMcrTv1pbNibZGLJ/axmVfF98lYZrbLzAoO88UURwEJVjAGoGpoZ7Z4J
 bw7gsaZcpPbkQaa5OsWt0P2my1v5gUlqBLJLwW6ZdMN894HiZwDIras3ad81wH5VRh5c0rYEkT0
 95Sf+U0+Q8FjvE5PlXg==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1fc8a8 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=25KcwLW4Uu4SyzGK1xAA:9
X-Proofpoint-GUID: qxR2hK9TXW3ynlOLft0GHPOmee7LG1OE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

Sashiko found that generic cacheinfo doesn't support platforms
where L2 or L3 may have split caches. This could be true for platforms
like powermac or fsl p4080si. Since failure here would cause CPU
bringup to fail, the move to generic info for powerpc could break such
platforms.

Provide support for higher split level caches. Cache the level info of
leave when traversing and get the next firmware node when level doesn't
match.

This ensures no impact on existing logic.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 drivers/base/cacheinfo.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index 5c65ae978635..857c0c109d52 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -320,6 +320,7 @@ static int cache_setup_of_node(unsigned int cpu)
 {
 	struct cacheinfo *this_leaf;
 	unsigned int index = 0;
+	unsigned int level = 1;
 
 	struct device_node *np __free(device_node) = of_cpu_device_node_get(cpu);
 	if (!np) {
@@ -333,11 +334,12 @@ static int cache_setup_of_node(unsigned int cpu)
 
 	while (index < cache_leaves(cpu)) {
 		this_leaf = per_cpu_cacheinfo_idx(cpu, index);
-		if (this_leaf->level != 1) {
+		if (this_leaf->level != level) {
 			struct device_node *prev __free(device_node) = np;
 			np = of_find_next_cache_node(np);
 			if (!np)
 				break;
+			level = this_leaf->level;
 		}
 		cache_of_set_props(this_leaf, np, cpu);
 		this_leaf->fw_token = np;
-- 
2.52.0

