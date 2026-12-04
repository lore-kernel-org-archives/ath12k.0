Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078FF606A32C
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 21:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fhG4NKEH;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GqN8dbcz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nD7W18wxvw1QBEpnP/qo+b/ofVFVyC8rhCOMQP30/EQ=; b=fhG4NKEHnG980H
	FuL7VymAzUUnMHToxJNyX9y9aoxY4KA2EyxrKjpIW1Mwtdn6HN30ovnIhtYFdOpnCDZqw/EzMl2Mk
	LxK/wN3a/QiUCrbyOXjS4pT6UNTQNwfn2/XI7WbJAs7l2EJQwX6XvrWEPjsc7lT8LkcjivZeVxOgF
	XEMf7sxiuACUVWcClymDSR5ZKk1FUsq3XPn0Ln1XQkKOAIAI3+b19GYhVEjI42DZ3FX7yFuLYwCY/
	j6Oh1ppqoCpcTg40LGXVqzeNYYbVNOF4HYWg1jgMFXp6yLB017J/hgKggN4o0Dl5gg6PlBZo2iYW2
	NAPVy68RdH+K2sHaFemQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbAU-00000001afW-3K3V;
	Fri, 04 Dec 2026 21:50:14 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbAP-00000001acj-0MYY
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 21:50:13 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so19054966b.1
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 13:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796421007; x=1797025807; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nD7W18wxvw1QBEpnP/qo+b/ofVFVyC8rhCOMQP30/EQ=;
        b=GqN8dbczyvRzjO8DTk8q54ONb+zKyWOeyOWI4eFEosFmvGi83pAiGyKQJ4HsE3jqbd
         YC0jRZ0WUSZj/Xuey9FIFA/ooYLcDypuAAmLVgYsgve9u6B5hBEEfT56GbykMIC7dFTT
         32V661Y/tRb4HZyr95yu+Pm6bO/LvWtErpKBMWPmeKg7klWOPZ0akhdCbg2cYh2EjWwA
         bSVBSg+chuGhXUtah3oilOq4vrGLWeaFLcWVLRNAq1UOzYf6vH8FH+GPDgiHq5dNeZq8
         TLHeCROtPd0yW/MohHbruYoPziOWt0iPOe/pSiCO4pape9payY+LxrpMo/QiBxtcQ/Kj
         h4AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421007; x=1797025807;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nD7W18wxvw1QBEpnP/qo+b/ofVFVyC8rhCOMQP30/EQ=;
        b=k5AubnHovMkL16nM8IWmAVZYYpMHOtgLnUPhZ7726Y81AgevzdYT3I0wGUkAjbtiyJ
         4lSIJXPJt3dyoHtU6EINMZ/RSXXOoXnhvDpQ1n8LTjbktNs9tZ1t7FqDDoHdbP3lytRm
         ESpEw9oYTTROxZOWAkj/LGH9hlw4F3aMk+32zYWb33oDQHTy+Cr88QCbVC4Ku+BYcL4G
         kG3oCMdw/mXX8MVY4476NQXZ9ZnJHMxbujZdzXkDIiAmPkbM45bJQAQfLBW+bSTM+OUz
         HrQXFteENLZkbJ4CTv0TcmMaGEd97EwBYHVMdX5WGZAP9T6WK6PTMgDnvY/9lsH7/ez3
         LGYA==
X-Forwarded-Encrypted: i=1; AL+hErG1vRoPmysLo3+Ht3EGMvAOMDxQNj+9cP/VmkXcYDWumdF74xj/8/gzsH8nmlf4gbxE0a6LdCA=@lists.infradead.org
X-Gm-Message-State: APuU4Z93GwxHA4D2S+hk0bbqDZCM/f50E4ZVW7lwCuuf3lvUV/+0muN7
	xWmY9wowt01phu2tDdIuZpvW7fbc6pOapLU4aUmGdrg4nSqbLHa9SlPwSmJg314OLA==
X-Gm-Gg: AZFdTZdZN9w/aISXJ3vRKL2YKXhWUBanSe2WGT6fRImu+n4cIAIYUDYH6mCvelYgDAK
	8BwI2cfksGrag/vKDr0kdtNSY3JLxozpTsMEFgPCLpIaJgBFBtvmp5niup4IwkKzr/gi9UGgP1A
	Wn3ZC6SMKTguqmpPphFyeiEdXKen1HcbpH+ZWdPb7M7sLIyMvygavIMdEVc3vnbfkJDY+5JkqTF
	txpXIWqhkuV9McqcXr96mN3DQqeZhmESdQRQu8c8zP22sO6vaZ5Ez77vPvRkDbXeOKpSX3HZYut
	JfWTL1GVu1I6tJkvQk0DymEPaFXL3xqb8hSlwbcYs1XOai8QVwWaCpiuMqJFG4LODL5UsptO6qs
	BITnE7QhVBrmb5FBe63WNWCYALZZ3o1wxxGlq+9wWA6Sh0bXSA/Z8ApPc7UDq1NpTioR9gDsUsA
	HjIaaqyQVf3bywAvTJuFRRlomiH7SqtP+I8iLuUkleatnZemwYbaBXgw/MbCxdATCmn52F5XYLr
	XNaSstRkG+91TsB7QyXbFDNTWdcYS4otqaHVJNIpjgZRnMy9QoWS0tHgMVausCccI6CO1Fcn9LD
	eoqL+wYzPiDbtJhBnMtp5FBDrsdMZ4zPuas9rywpMtCEOBofdEzL5IoisrpL5WLDtnmXu8XX8LL
	pmYObj05HFtNSI4rmzuhQfnh5KydZlGnEcpCm0Bfg7duc7fKoAHcW1monr6P9WFfsgRN7vMd5JA
	dbTBOZ2qGgaz8mYfrZaLZj8pMryUJVPAaOTRyFCc16HabMDD026kQpfEymGp7d9lKEoqRgxdXg9
	k8WFyGAH5e0U/3ADLzv6cXFiGRB/KEFbeXm2RzxBVBE3Y99Yz23bVLTBwCVBfZRhpZkoTPOR/lJ
	GXDeuc5QZhsTMEzo8CpZJRaykgnnLsVnAgN6SFYbYg==
X-Received: by 2002:a17:906:ef0c:b0:c52:3394:f56f with SMTP id a640c23a62f3a-c52621c01f2mr256564166b.17.1796421006601;
        Fri, 04 Dec 2026 13:50:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3805a6sm167332766b.28.2026.12.04.13.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:50:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: karthikeyan.periyasamy@oss.qualcomm.com
Cc: jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rameshkumar.sundaram@oss.qualcomm.com,
	baochen.qiang@oss.qualcomm.com,
	quic_cjhuang@quicinc.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	quic_bperumal@quicinc.com,
	kvalo@kernel.org,
	quic_pradeepc@quicinc.com
Subject: Re: [PATCH ath-next] wifi: ath12k: drop decapped frames with a source other than the station
Date: Fri,  4 Dec 2026 22:50:07 +0100
Message-ID: <20261204215007.13736-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <bb9e02e9-6738-4aa3-94b5-817d01c3a747@oss.qualcomm.com>
References: <20261122210809.2087836-1-julius@bairaktaris.de> <e019d2d7-de8d-44aa-8fdb-e6770938c409@oss.qualcomm.com> <20261128115312.428133-1-julius@bairaktaris.de> <bb9e02e9-6738-4aa3-94b5-817d01c3a747@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135009_158574_E50B57A1 
X-CRM114-Status: UNSURE (   6.20  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/2026 6:54 PM, Karthikeyan Periyasamy wrote:
> This frame report as address mismatch error
> "HAL_REO_ENTR_RING_RXDMA_ECODE_AMSDU_MISMATCH_ERR" in the WBM error Rx
> data path. So no need this code change in the regular Rx data path.

ath12k_wifi7_dp_rx_h_rxdma_err() drops every RXDMA error code other
than UNAUTH_WDS, DECRYPT and TKIP_MIC, so such an MSDU is freed before
it reaches mac80211. I withdraw the patch.

Julius

