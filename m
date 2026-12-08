Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735928;
	b=sMfZI+d0cBM4VOrNTI6Xi1p9erQFWvvi0tCAJsEkOYKwIM7OT6VogYbfz0B9+Tg5PFsD
	 RumNXmn7qAXtJMMW+9Br/R8i7RCeRo6bjSkYO+pyVBLCl9HSKidMHamKIJ7YdPgfBF4pg
	 iMf7s51neBCApjzl/lBu1OCjg+TL4tnw1KJ8njK4M2ELkSRE1mLr2qO8fk4QKHqAEhhIq
	 y4qoxPYS4mpbkGrWhCgljzINklrnK0GhzGXlC33hj4YBV99hCbjiY9IVqwKuNBZhY7RPX
	 P1400H+frWpsIHs5ZXgAWqSrJ4lzWF/BMs/Uc6ai87xzX43tdln4l5cLFAygSl9RF+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
	b=OfYZG80+IQ9z15AakL211ttkRAVEneQalfMnLBFB13P711Mi0v5mmzJOEXJspfreap10
	 jed0KGKeSRKT3AptDmIS01Y3ciYhieXAv8tdIfEs24NsCY70yJ5OynJAAqkBmZBHGxcd5
	 rWFGYtyIcVxQvxnaH+cp8UXvm6BDiq38FEqYVK5moenRUAEk30OKLbBjq2nJ1rTEYL7ty
	 udLLFPoqeE+2CwthNCmb9G1KNNWlqkkISYESkUutQVpteRetbiZK7+eM/U8Jay/wUtZHk
	 KunKYoOiziLaGD4eVmKBHEeXuXZpYrUmA+i4hYVb7roq0rh3rld2hVyf1UBd1UF/osA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fyswO3n9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AGePZUH+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13A1606A31D
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 13:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A13A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fyswO3n9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AGePZUH+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBHaX2219548
	for <driver-core@lists.linux.dev>; Tue, 8 Dec 2026 13:18:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8
	IBzrwOHg=; b=fyswO3n9Y7D7GoG8bUby/6KDpYeMhHmJ7jzX5jYvvPN6TxdB2Mz
	0UeRLaq45clz97qaCTVFf3YeDPCNdEGuP28nIVjn2czhn1uMvT9c2soF9g5fyW7X
	XcNchtfM2WtjBGdnxFZ9XieklcKkGYmuPKY8dFFaIKJPT8cJaslJ1aigtRMZwPlZ
	YGtAweB7QdUmatsLr2XuQ5p7Lf/sWhpXElJvHsXX5ZhVkajUSIfeH3wqPPSEkDnG
	Ag/cT3KbEhRjuO/6qCBViykB1Acis+2P6YksV2Pp9gs7/VqrBD5OJyey5Q8JC+Pz
	+efMF6AnN7xEYQ6h8hZzO/as0ULMceSmufw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp97cr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 13:18:46 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495a1f5e47so664820885a.1
        for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 05:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735926; x=1797340726; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
        b=AGePZUH+oL8/2p0zPaPmrMmvDz1mnf13OBi7rR3oJm1rgh+pJ+mmb5VC+QhOVV4frN
         VEr+6+snVgwa7B3ny22xGrvLd8tSB+nZNdEY83eGVA5tPel7VOmkz+v+u/hsvwBHAb81
         fnnnPaWvnYucXNudRQMAAegx0NLuFGNmQ9Q1eJ7gaoM/qmv4EYvhVWLLyyubkx1nkqP0
         Lj59VaDUIMiJD8rptjOYnW+xgDKE2LQCxAaZUgAvgFIRuDaFmM4j6X6qyB3ozIWPbxiq
         pr89OBe4r68l0eKgUZ3tNT5B8PgTAJxwazb857zHtSs03TAP70/usy3NqIdTk8WgZmoN
         LbvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735926; x=1797340726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
        b=SLKY1KZ9B3E1wVd1NNNs0bY7WsOQ/QlRa5D8jcyd0qxk4R+pi8jDwvqwkUCq7A274K
         jr3JuKLAlo+2Rf2XVg9XOouJxAaUPD/rWdKbNFPZVgxFhIR6qJtFg2KUIrm5Eru84YGX
         P1K9GDKYZUpg17p7boVLuQyhWfqesCnWoHNiy/3/dtdfhwc+fCuXB+OfGIej3FdZ6H6P
         FyZcvs/mIjhcHqQRKEm5HtmiWOR0OWQt3iS3FTrE11eC86ORKwgIdzOpupQTJS27f7z8
         V+dszaFMCfyhBN1xpnjiMVeaYtEAB7bAfy6NxFx7tuWteg97b39MzI/0PRFSzhA0J3TD
         zngw==
X-Forwarded-Encrypted: i=1; AL+hErFdE90GOjgQgQ7yj5H06k3/KMqsXeUmxVD6j//+eAr6H+l/bEhJFbDMtwSya8w6MwxtwMGQB5LzO89d7A==@lists.linux.dev
X-Gm-Message-State: APuU4Z//DpfI0LgdRbSuhPDsIqqD3zcggwn1+rOkmmRGTkqS6vmXVDCC
	B2pWbPf3qHtz18OxjvRQ1Ykb2tuHCoa7aufR3FxDZ1Opp41eHJSlRGqq0fREhkx5aJWDwuOX3GJ
	JAkKVkwrMTfNNcwvhypSNmuNY8Hr3N/Zamz6Z3Ca+fAObf2zhpVyAWzQzU/KMiS/9vQ==
X-Gm-Gg: AZFdTZfFRD7LEMkQf6uPgNVhOrk5+rIpsAU4qXAhgoJlaucBSp2YFxQSaWFcuf/SpOq
	aIHLPHTkiVd5QrRoEXzucHYaXFkBgj8uKXmh87gnU+88DV/2IBgbun2M+Mb0f0xpkJxJY3+TOh1
	Qcw4lvtdOD3dzE7RAPebbPVDLZuThyilKnGf3Gf4Ot+UGZjBSBeFhDbfzuacxTKm2zRlDiYIQjU
	v/u0H6DWfRVTHSWBdpAE30eDgyi0e3Ub7KMePc4NUmzJUbX+ojqkxww2fb7IAT3+LdIbHCXWM8z
	sUCso+sM9oWpv9UsATbkVFEWPslXLTfycqfWU+9tgwhtvvZFyLxcvQOZgppPtn6tSHJiiRIBZxZ
	agoei6L+EwyIxyR77LiXfI6pepR2TsmU7H3yiLpSYtipFSR7yQJHfwsLtr16F73QvwfAiZRxcgo
	Hw6S18DqJraobot159VfWxPxS0QOKkhO4=
X-Received: by 2002:a05:620a:2702:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-94a827d7dabmr2055746485a.23.1796735925496;
        Tue, 08 Dec 2026 05:18:45 -0800 (PST)
X-Received: by 2002:a05:620a:2702:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-94a827d7dabmr2055742185a.23.1796735924992;
        Tue, 08 Dec 2026 05:18:44 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037728e0sm42154681fa.7.2026.12.08.05.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:18:44 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending sync_state
Date: Tue,  8 Dec 2026 14:18:28 +0100
Message-ID: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX3JUeex5ImBU1
 rRdLoD4f5nIAbDWJg/XgF5yoYB5Mf+rusA4Q041J+NzFhFHicGBynJ1JKizWR7PEkQxpQgSKcFC
 RaU3UcHxEE9vt4pN3Ip5Q6zHk9OdzJ8=
X-Proofpoint-GUID: XUkTxrTy_2p1_PL45QV1skyLAK3dVd_R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX0kVR4hcIfKFy
 SyzkXHQ5BHe4ar7Nhb4dKn3Uv0FSF52d6ZQQuIu7C+ZWc5B39yRhcYSNO2e1q27tQeCJXSdQIQr
 0oplbeMLpeufLpD8Ynom+r9ACkydygDdprFuqKk4T1y3IuBeF/fHaMhmk0PJwIWwhBkYS7tHGwF
 JeklTeV+SabiXSiibm/dp4ApOb6RnLgsZVzkumsucgcwM8a383EhluViCSesE2SY3vddz38p19m
 wHsjQ4ftImlEb7gJPlM9cNWwPO1G29Mxt4Kmrw1Nutz1hBnXP3rot84m4/0rYmak6ysDC2NjIfi
 YR7qL+q8eR4yBN6aQNX5w4BiYWE8Skfu+YO0xgrs1mhd3Qp4C5HvSvjo+MfQPF99skFvK7He125
 i+I7lEc+d5qhNrAQ2rZwNEF2tQchiTKaSYsw/RkBPaEvgviQPkflLzsGlUmT5gBtoHinbCQwOpO
 WrURXBPJd59P6ot92Gg==
X-Proofpoint-ORIG-GUID: XUkTxrTy_2p1_PL45QV1skyLAK3dVd_R
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b1803b6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=BbXBxWs0C9zC-EYhXv4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

The message that is printed when a supplier is waiting for a pending
consumer may in some cases be misleading. More precisely, when a supplier
represents multiple providers that share the same OF node, one expects that
it's the provider's device name that is printed, rather than the supplier's
device name.

Unfortunately fixing this accordingly isn't straightforward, as we don't
know the provider's device at this point. Instead, let's improve the
situation by printing the supplier's fwnode, this should at least avoid the
confusion.

Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---

Changes in v2:
	- Moved to fwnode instead. - Saravana.
	- Updated commit message and added Saravana's reviewed-by.

Geert, I didn't pick up your tested-by as the patch is now using fwnode instead
of the the OF node. If possible, please re-test.

Kind regards
Uffe

---
 drivers/base/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..9ac1f18c6b2e 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 		return 0;
 
 	if (fw_devlink_sync_state == FW_DEVLINK_SYNC_STATE_STRICT) {
-		dev_info(sup, "sync_state() pending due to %s\n",
-			 dev_name(link->consumer));
+		if (sup->fwnode)
+			pr_info("%pfwP: sync_state() pending due to %s\n",
+				sup->fwnode, dev_name(link->consumer));
+		else
+			dev_info(sup, "sync_state() pending due to %s\n",
+				 dev_name(link->consumer));
 		return 0;
 	}
 

base-commit: a171744d9ee20093c44ba17fbf1928bc8bb427c3
-- 
2.43.0

