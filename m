Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2EA606A32C
	for <ath12k@archiver.kernel.org>; Thu, 17 Dec 2026 17:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UwDQv/qY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VafAowGn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v8FPUFmSCxOurV3fJMgn72ni0pi6s2YETd5w5oq2LpQ=; b=UwDQv/qY/79fNdBVM9nc2S8q6s
	Sk5j5wuD3cuCX6Ur7xWwKyuSdsxx3quDkFAKSDhTzMrst55ysTborKY3Wr1RPs0DK6IGD08RWYnmY
	ZflTvNRCqKDWjNJx45gPU6UJfxIG6dbSY53FAgUrlVl+KVr1bCsmX9CjYyYXM9bEzZtmndlGtWEnC
	ZYBSGhwq7+w3VatWluP2/yNGYQIwl/7In65BDpywc2QyrCowqCq8HzTGc0CMh90/BYlIY+ZNUYxl6
	m06J4n4moDi5yv6Ai57roD+t260j4LoJ5s5Wfgh3x7I2x4jQVSy2g1H1xe8CeC+yTJpodIWt/Z8/h
	DWcFS/BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFZq-0000000Ha0U-3uXY;
	Thu, 17 Dec 2026 17:47:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFZo-0000000Ha02-2g3s
	for ath12k@lists.infradead.org;
	Thu, 17 Dec 2026 17:47:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D23B453F5;
	Thu, 17 Dec 2026 17:47:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797529655;
	b=L7cPNXe5FCLjhQuAH5N0tBMSbVhxXVIF4Lit35a2XZQhZSItuMFlopUYuqsSgL49XiP/
	 70LTK5S+KOVN/uZ+KChV/G2E/1Pca+6E13HKWjOEqgK7SQcSVFGgfQj/L4swr4X/P7AUJ
	 NfEH/2V0e4YHDUscCOetaqcfasx64yuvnBYcWUXxESbAz1I88seDTm6LQnEjfe1wLOdB5
	 i5Jo9WJevjpatd3wytNEU7UcHtul7WX5xeHLqoSehYwahO1daRRzO8WVt+v6vzEooU9bH
	 9jq/zL4t5TfQgx9Ju7bh57N3YfxYkDXyCJmc0Yreloo342DCPpptjAkQGCkG6BpvGog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v8FPUFmSCxOurV3fJMgn72ni0pi6s2YETd5w5oq2LpQ=;
	b=i7VWTHnj9ao6pUwK5B2c6ATgWDlEusUR1b7jdMXbORc5zVNk0JU8Ozb1NqlMQaWMDKxv
	 seC8t6pnrYPB/Fn4bKWE2wtdDP3+/7pVUO6s7K+GQ7XEuJlSviGMGv90YulJDqD2gg9Eu
	 7SyB/PQH/VNJ58ydlojQTQOBf1wIMJzOYbFNNObx6isfsVjE28an844sraf/LgeO1TZ/3
	 6meCIlHHml2VR/CdGgrgorL87YvPvxQSLVz+SubCMAEVBAU9aOpJFmgjLi0qbADoIziFs
	 ZyulnCo2D8cANgHJF7F1bCzpRaArqNId5hm2UAaTNofQrk0j9dXGuREIkiiOa8LgbVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 577E31F000DE;
	Thu, 17 Dec 2026 17:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529655;
	bh=v8FPUFmSCxOurV3fJMgn72ni0pi6s2YETd5w5oq2LpQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VafAowGnHPSVBSDI0vtwOvf9LjwJwHMUW/iNRCX4shwSHh3ZIXa+Q9bFgV57f1Fd8
	 PMX6ARtZPA6ckuj4Vk8V0eO+SU072rJ3FNTsC0BbyRk/Ed+6uNStW4hCP5kMRek3Dz
	 SK8+1M2z0VRnu/UUmPf9hr2KvWVKaPGYQopLcivFqxrzrVJgFrhprycTnNJVHG4l4Q
	 UG66LItiyXRm13zSXcXNkBJpslnRrtyUbzW3SMpvE97r6Xi/oJiesToY/rA4Jvt98B
	 PGzuC4kVrN9vspCSuO8JEgxsNVZvr/PJ2E1uzLOeMElOAWtSsMtiQOXW59CYB6LUCF
	 QAlasb8kLbmbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7EC441196;
	Thu, 17 Dec 2026 17:47:34 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 11:47:34 -0600
Subject: [PATCH RFC ath-next v2 1/3] dt-bindings: net: wireless: ath12k:
 allow ieee80211-freq-limit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-ath12k-of-freq-limit-v2-1-8aedc1cd6c90@gmail.com>
References: <20261217-b4-ath12k-of-freq-limit-v2-0-8aedc1cd6c90@gmail.com>
In-Reply-To: <20261217-b4-ath12k-of-freq-limit-v2-0-8aedc1cd6c90@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 devicetree@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797529653; l=4036;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=J+Vs45lpdC3OaegIlB8EyF284N9apCE9C8M0gJ8PYMg=;
 b=hFi3rcnbW5Vq+v8CK9WHvXjQeQxxaCilLbu3slQbIioWUjeaq8s882rehrBqTuDsEerc80PYv
 HXmTVNAUMKACiZYyLQDk9JFaqvRBew+uPFY87SMU2EdV+ZhDjUjdYXw
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

The ath12k bindings do not reference ieee80211.yaml, so the wifi node
of an ath12k device cannot carry the common ieee80211-freq-limit
property. The bindings of ath9k, ath10k, ath11k and mt76 allow it.

The property is needed where the firmware and the board data of a
device announce more spectrum than its front end serves. The case at
hand is an IPQ5332 access point with two QCN9274 cards. One of them is
wired for 2.4 GHz only, and its board data announces 2.4, 5 and 6 GHz.

Reference ieee80211.yaml and allow the property in the four ath12k
bindings, after the resources of each node. A later patch makes the
driver read it.

Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml  | 5 +++++
 Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml      | 5 +++++
 .../devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml          | 5 +++++
 Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml     | 5 +++++
 4 files changed, 20 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml
index fa64c8aa56f51..bf4d05ab09fbd 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml
@@ -52,6 +52,8 @@ properties:
   reg:
     maxItems: 1
 
+  ieee80211-freq-limit: true
+
   qcom,calibration-variant:
     $ref: /schemas/types.yaml#/definitions/string
     description:
@@ -84,6 +86,9 @@ required:
   - compatible
   - reg
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml
index cf3e1fd99c12d..47e9308966857 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml
@@ -27,6 +27,8 @@ properties:
       If present, a board or platform specific string used to lookup
       usecase-specific firmware files for the device.
 
+  ieee80211-freq-limit: true
+
   vddaon-supply:
     description: VDD_AON supply regulator handle
 
@@ -73,6 +75,9 @@ required:
   - vddpcie0p9-supply
   - vddpcie1p8-supply
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml
index 18cd91e2728cf..570b882f268c9 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml
@@ -150,6 +150,8 @@ properties:
       - const: q6-caldb
       - const: mlo-global-mem
 
+  ieee80211-freq-limit: true
+
   qcom,calibration-variant:
     $ref: /schemas/types.yaml#/definitions/string
     description:
@@ -210,6 +212,9 @@ required:
   - qcom,smem-states
   - qcom,smem-state-names
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml
index 96e1646205740..43703a4bc48a0 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml
@@ -56,6 +56,8 @@ properties:
     description: Phandle to the MSI controller.
     maxItems: 1
 
+  ieee80211-freq-limit: true
+
   qcom,calibration-variant:
     $ref: /schemas/types.yaml#/definitions/string
     description:
@@ -115,6 +117,9 @@ required:
   - qcom,smem-states
   - qcom,smem-state-names
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:

-- 
2.43.0



