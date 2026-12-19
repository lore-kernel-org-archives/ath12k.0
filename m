Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BA7606A32D
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 02:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2DH4nVyG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anRF+0rU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L8jTbwy6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=; b=2DH4nVyGkSkT8C
	Vxh5HxyoqUmYw6hBFS8eQBMLrRZGnpT8WIaIwbrh6SzZqmLoNRlGeaFhMX/QpvryoJwPC5yEuLoLB
	yQlp2YxVxGeJJuxikAPHRAMSCXvKu7KfbR/AnJZVJDmQi3794kRyD8Y1P9HNnj+by7l0u2N7UaYpu
	ccExTM+7NwuCMUeOtakxHU5VnbqvJ+xec+x3m9NP9rUp8S9mX4EfrfcTwzynQ5UHATP7r5ytpQ/0G
	hoCi284XEgK8cBnx56O2tPxP1zhfRBBw+Q/ycQHa+eZby2C1RzyXoy2eiG/O5YYZZWEMN+UIvToPL
	tAOGAGfnS2xaaJ5Phs7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0g-00000003vr5-1cwe;
	Sat, 19 Dec 2026 02:17:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0L-00000003vdw-2V3P
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 02:17:07 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR99L3118990
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:17:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=; b=anRF+0rUKGRzlUge
	gtKGoGecJe6CY7b5uN4OTiZ2NNVcvL5MB3/4evmh9nWtnG87F+9Iw/l97AtYekcs
	vJaZIFSBbRTsOJHEM/yJ+xR9hkbD1P7ZGYYlMFESxU0cLGBAyX5bLWjTjlkQm8xn
	JComuEXxriDsd57/HAY1lwWppylqc3k9mcO0eIbaLQaPPrDo19r6qfQ1Xigg54ls
	Bn3pSSvkE9hYe5+LBN+xMLYBk0ryCJU3c6Yl4cYUnER96gKQnfSFO3RVwPR9BaRo
	fcE0SL6HWEqgCluXisk4r/wZtAdfHMfAU6XO49/iU8HMq0GCe6Mv70EzmJetdayD
	IGMdTw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3tqca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:17:01 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so1698809b3a.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 18:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646620; x=1798251420; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
        b=L8jTbwy6O4eQ0CBOklJhjpw/SWeDPL8RIlFLj3Eri37q7A5q2gukGhE6C0YzoofIpk
         R5ldZIuO0WA4VJpvaNGxZjv7Z16WHxNU1Dg1VQ15RW5ywUfY+CYtY5789hDnzAQPDMFj
         bjkxBsvzvQWxgLt1/FFpLFfd7vlEqVCqXwtWsw8uhdj+UE51ptzMhcdbNm7yV8cGyUGM
         odSIZHH/oGWWy2TmiFUIru24L+UGHLqbyHqXq4WfWXNf4LhPyvDhaSz6IFgogj3T9lvu
         JBK9ivSfmbo2z1jHu5nMvkb91gnDocKWi4OXY51p31sPHkFvq1zJslHzhgBGfqBOvjYL
         vs9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646620; x=1798251420;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
        b=njPsbSRQNM7/t7XvdTtxDaaH9uUotz4fzNZI9AE2z6kupIeIDYV2Tk4qaOl87tcAPU
         GLGwbw3n7edhdmF7JTkIOUIY693dlhzO7+kOtyQLEC3BqABaK13uxR0BDxljLWqbLWR5
         IHTyccLJS1/rvDgrPj2R/2jU7l50Mxx+pLPrKt+pK+uLJ19PLN3D5bisjsiH6gRiRyRJ
         5waK5oHDaaJSzEjY7KQMhyQ2P4ZeAh2mx0PwCh8553cid9w8ye1wumiNUetWK1Bdtrjg
         06AAlCw4S41Ku18Cq94CrlNspc9F1YzsDqK/K+7oJlwdhA8DYXPHRVizf4ioo4IsgDQf
         8xGw==
X-Forwarded-Encrypted: i=1; AL+hErFZpX1fP/gVMmHokVHZxrSfjLjd7aTo/WK5aLVdI5njNPcvf4YuXrbOJt7AMbYBFlacuSBs4g0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFaRZ2o5Da9bSLLYv7lNyZcrTQF74Og6C6hoeshdw/I0mrCbw8Z
	E19fIHQ/DvvKSqKGUrf23sbu40pahagw7U0MVt3986GyiRA7sPvE5+Xm6bdTEsNLEBF5QTTN8L6
	H7IYTHDSqumeisjI9zLzaQvszK/xvCZ+nAiOnpei9cbTlPs0VCxGIGP8CUQe4D5lH
X-Gm-Gg: AZFdTZd3Wz9l0rqBDb4nYsxLEAutZ3ECC1Vhd6ddb2Z55z7l6Y2TVLocjPDhDEB3tpW
	eRtvuYu8YCP1j3GRCR8zm9yWCXFCucvq372x4DyN3HI34ozn3cx9g3smszygJQZWW4Q8dyC0Ews
	hO3YPpqrObCFpzurjmPagGuC5AA0KKGbdLlk7jhJnFyWmf8E3eS/1SkS/U57a0TcWT8EmwgOqcO
	wq+3vPTepPi7JWuBfB1jTWh7nLjoqzmYxr2LUHHKxA5ZFG3t7nBIUTGth/lt8aUa/8KFX4onl5b
	1rflWAsXeuR7U6RgZZbm9TCF9X+UoAllWBM6/8tOHVAUHKVX9O292RmML2UBRUgCcF1KMigV8B+
	104pAmGgQZZOCUhQMxhOkKiERI4ukPy//x2iJZAIxN6Wc4n7VGh3+E6AW1lSxiR3DC+v1St1KC2
	thDXfK3iaPna2vUeZziZA=
X-Received: by 2002:a17:903:1a6f:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f590d90ea2mr2063545ad.11.1797646620317;
        Fri, 18 Dec 2026 18:17:00 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f590d90ea2mr2063245ad.11.1797646619836;
        Fri, 18 Dec 2026 18:16:59 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:59 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:02 +0530
Subject: [PATCH v7 6/8] wifi: ath11k: Add support for MHI bandwidth scaling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-bwscale-v7-6-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=2825;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=00qFRlBmsgrZNkzmQzVjR73weDySzBF2Lznxsr3nfCw=;
 b=ajqTQWzDpvodKTdfXqy/ahgNbhYLVOjw4K5VNnflf+rbxD0bZZT+LeWvnwcGKdpzVB59HblNG
 SU6HJ5BK1RiCgHxScZx38hgmCYjDDxRHfu3eoLqHx/0UKvK5cP2n6RV
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: oW09KVpHwRenusC0MOKM3TWcDftB82nR
X-Proofpoint-GUID: oW09KVpHwRenusC0MOKM3TWcDftB82nR
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25e91d cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=7uZxxMFRC7_hs3sx8zEA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX34iKuf8hxnWA
 sD3OJMd3FvdH+zbYUwFoGCoV3gFNncebjA+BK+cIePy53nInqZqH7rNtIUKkirHdOXzsnqLhN93
 iCprGcHKFe+iDg35WszNBHZzjlUfyNskAk2fscOF3ZiQSbgbfQg0UzNYP3jRvmHTwgxUFiaYeaM
 pcPAV/gRb7pBSGJCliSWgn6AmXRvtBGq85LUsO0fyVjFqHatg/4dA9Rcw+552p8Rrqgle8SCq2j
 nyhH6pPwIStc50sDStCE3wBL3JmJnUAVukd2iCpz62x96TD5n+iMhtl9O7F69KBHeDG8yNQnFs+
 GMFxDBzmS4i6S3ffIHjLg8S+USV0HP3IMBUmUIsACf6Y3DyRdu6tUu1iO6LeCOMiK9K+eALidJt
 bJIPrCGwqKfinOYLZWcITK7i3XKyJGs0m6EVH3ZA9LMvBEAJJekpUz8rTh0fDHzj485N4ujlQwW
 QbRvX/CfUM+jgHQbCnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX7By5Bfx0lInL
 i2tmot3/KyTMJTtd5gnpjMqbSJu3u32CEa/tjAXn7RWs+9hl+DIKt4T2rWr2LF+1Q5Pfz3MD3LP
 z4PV+kVIKXnNCBGuNlCd4+Zj3oxtHrA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_181705_038622_1BF795EE 
X-CRM114-Status: GOOD (  13.84  )
X-Spam-Score: -2.8 (--)
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Miaoqing Pan <quic_miaoqing@quicinc.com>

Add support for MHI bandwidth scaling, which will reduce power consumption
if WLAN operates with lower bandwidth. This feature is only enabled for
QCA6390.

Bandwidth scaling is initiated by the endpoint firmware based upon the
bandwidth requirements, if there is high bandwidth data endpoint requests
for higher data rates or if there is less bandwidth they request for lower
data rates to reduce power. Endpoint initiates this through MHI protocol.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04546-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Miaoqing Pan <quic_miaoqing@quicinc.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mhi.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68..65637fba92d1 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -20,6 +20,7 @@
 #define MHI_TIMEOUT_DEFAULT_MS	20000
 #define RDDM_DUMP_SIZE	0x420000
 #define MHI_CB_INVALID	0xff
+#define MHI_BW_SCALE_CHAN_DB 126
 
 static const struct mhi_channel_config ath11k_mhi_channels_qca6390[] = {
 	{
@@ -71,6 +72,18 @@ static struct mhi_event_config ath11k_mhi_events_qca6390[] = {
 		.client_managed = false,
 		.offload_channel = false,
 	},
+	{
+		.num_elements = 8,
+		.irq_moderation_ms = 0,
+		.irq = 1,
+		.mode = MHI_DB_BRST_DISABLE,
+		.data_type = MHI_ER_BW_SCALE,
+		.doorbell = MHI_BW_SCALE_CHAN_DB,
+		.priority = 2,
+		.hardware_event = false,
+		.client_managed = false,
+		.offload_channel = false,
+	},
 };
 
 static const struct mhi_controller_config ath11k_mhi_config_qca6390 = {
@@ -311,6 +324,21 @@ static void ath11k_mhi_op_write_reg(struct mhi_controller *mhi_cntrl,
 	writel(val, addr);
 }
 
+static int ath11k_mhi_op_bw_scale(struct mhi_controller *mhi_cntrl,
+				  struct mhi_link_info *link_info)
+{
+	enum pci_bus_speed speed = pci_lnkctl2_bus_speed(link_info->target_link_speed);
+	struct ath11k_base *ab = dev_get_drvdata(mhi_cntrl->cntrl_dev);
+	struct pci_dev *pci_dev = to_pci_dev(ab->dev);
+	struct pci_dev *pdev;
+
+	pdev = pci_upstream_bridge(pci_dev);
+	if (!pdev)
+		return -ENODEV;
+
+	return pcie_set_target_speed(pdev, speed, true);
+}
+
 static int ath11k_mhi_read_addr_from_dt(struct mhi_controller *mhi_ctrl)
 {
 	struct device_node *np;
@@ -387,6 +415,7 @@ int ath11k_mhi_register(struct ath11k_pci *ab_pci)
 	mhi_ctrl->status_cb = ath11k_mhi_op_status_cb;
 	mhi_ctrl->read_reg = ath11k_mhi_op_read_reg;
 	mhi_ctrl->write_reg = ath11k_mhi_op_write_reg;
+	mhi_ctrl->bw_scale = ath11k_mhi_op_bw_scale;
 
 	switch (ab->hw_rev) {
 	case ATH11K_HW_QCN9074_HW10:

-- 
2.34.1


