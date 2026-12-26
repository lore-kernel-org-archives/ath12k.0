Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A72606A31F
	for <ath12k@archiver.kernel.org>; Sat, 26 Dec 2026 20:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MWGMiX0S;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=R2WwXV2e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=; b=MWGMiX0SQSdrWl
	OqX0POZX9O4qLsc+EjM8jbw1GlGr92SdmkDIJduabHdZr8nkC1V4aXZXUeF4MIZdzi/iq4cW5i44p
	SXHDdmgUpaTTYoUpoxqKw56ElbW44fGCxTifTXKVBRFX1BEEUXuvm5p0Z+/72GZdPGSrBxAP4FeFO
	cJwwisheo1K5vbs0u3WAZFL20YLgE0QWa29lpyXKMONBXBam9rtZUbQrS/S4IEoMgWV1y2OEcIvF1
	EmsUN3FpeMPFb72UVfCF9RvxIoRITA3HA1pkVg4+pSJs0XE7PfGnmDDpT2yocpaGfeuOHkpOXnxqz
	LkU7LukyB80tE+EYf13g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYXZ-00000000C7i-1nLc;
	Sat, 26 Dec 2026 20:38:57 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYXW-00000000C70-2Tf2
	for ath12k@lists.infradead.org;
	Sat, 26 Dec 2026 20:38:56 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c566eb60272so662572966b.1
        for <ath12k@lists.infradead.org>; Sat, 26 Dec 2026 12:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317533; x=1798922333; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=;
        b=R2WwXV2eZL77RdoZ+FU7fkMdgwugngV8p5LNzWoRMnR5Y+9cdmOS5OHgJGHq0kbLBB
         UuC/t4gofqd4S6C+9z+XNLZQwXSxfqUzugYfMbzACtZKJsmlKYUnyIsTJCx7qsTviS7M
         Jfuet2Tb6qzSgiZUWllpY/7Nj9INJpZ3NRejQ3GMee5ndFy6pLZt5pdnFPvu4UNOfYSU
         0W3XmNGSRsy7/tPWpzfdJQweJKPNYh8+Kre0OLgjpw3VuUO5XRV+f5cvaavrnaykMZ8I
         nhdmqtcJpBYGEmCe2iH68sjHi7rdJ3AaB3CIwroLskAPdSIp6DqS4fSNSYkhP+irxb6I
         gC+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317533; x=1798922333;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=;
        b=WQxZUk/l6MuXnHefeDAGrVLt677sodZe2Jz0XKmp7OCwFLrk6vdUT4JlrOL2OXkY/I
         bh/xvmLUzQGQiLXvNhWBnLtev3JtZSVFjvyoJYJKSEWa88KBx1s/Gzr5GBxpOUafJrjJ
         ip/uSM3sxU6SABM6xb5nJr3rw2b+VQC8gUnwgdEYa2nT2Bj5oWeVD4ATM4c2v+PpBXxb
         NVOsBy5+s1r3gBAL7AZ6dofnG1dJaf3SqxXgPCbQpI4Gd9CwoEf2DzebSvVuL0f/hlwk
         J8a+nMSVms3ap3I1npLJvNKawIZPGSwzTzmQrXoMn42wTni3e8JULV4c7K3TfmYtb3jS
         rekg==
X-Forwarded-Encrypted: i=1; AL+hErHwjewoJszGphG3iPF7ys6NjGG/dbD0HL4Cgudfapg6UW/PS8cji7LmEGrtDlJmHZV+vvv/vu4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEY+r9Dk7fq1LU4HYHrEj0YzqbV7p5x1umQBRxkUdhfMAJk+/Ce
	dJgmGsfp9c5nwH4kxcf8To99UEhaY3N7jOvS7gFDOnAv1RzBA6I5ELXOKn/oEa+KOLlKwBrl3Xb
	leFk=
X-Gm-Gg: AZFdTZfcys9QAWjZvg+XeShiMFDmO3rtmUziojYEZeD6yfPaeVAzzTq++9j2u5IhAzp
	7v7tnT6+Irb0oP3UjdNegW7cQPxBbu1nISGf7lH//lYDR232kzGwpSzXjj65WDRN35VFbkQnbzI
	4UnnUj+Wm6lKiBDSZG42EdEcCOtMUDXtCBD/FdKR041Vylq8eeswkxMGNvyGKzkQ3QVONzOvAYs
	PLg6JjTuqDnvfMnkeKmkSYsWvqZcvz+7Ucixnos8Pg4SuSbUf8cKcQuN53k8gkyotFkvsM7oO2O
	TnCH9tmK4vDC0+jZBVHTTiEW18QG7iHlg+x7vOX1/Ly0Z2scfE0qz7jyyYTBfUWtksSU3pnULiv
	PVp1IsG/5dGYREuVC5/4iGZjFWOCCqocI7q3Xxou/Gk4Ol1Blygjmc3UW5zFyQK0/f7I2xTwzjJ
	th9gADhRtYb8mbOfiPmzTecmlE28E3USHyDpYVe5b/+T56RZP4Xtw542GxVcDAoerwW52BQsVcZ
	9mnqQ/add8Q4Jj1UBIgNEMWjPPjpn92jXhdNLXXQhlp4nnIs+jftp83uT/0+tXupXW26iIbB4kt
	8iQeiWqRiu+vdDWaA0XyXZ1WESy79v3eI27vor2cl3WinX76qGmV7X+0ffy0VqKcqlUA4rflG7Q
	yLRIhvoNszVVtixzizlrRKOooGfsEXrQFtzAP91y4kLhDIz5g5wbdUzc+ZPEb7QD5HMiy224AXp
	N/8i5NoGq2DsAKs+mOJCdSNyiD/Jr4OhWyQg999LnzI+jRSF27c6jEdeH+3e1TYPH7Y77iK/tDi
	URCmpH4f+Xagaf31xyghxuIP3cacDSfE8AI2ildqxFsmqsRT5onPvcJ0dyfb6KBZp8r/ineUnZp
	cKxQeqre2RiEFyykxJABD4sSUrmB9PpDgR2P3tmvkt2LBbT9ySOZ6N01ciPVNJAABR7Ljfh3ulY
	=
X-Received: by 2002:a17:906:9fc7:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c59ea94ba16mr1004362466b.49.1798317532775;
        Sat, 26 Dec 2026 12:38:52 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm632708966b.17.2026.12.26.12.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:38:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 00/11] wifi: ath11k, ath12k: monitor mode fixes and filter flags
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:38:51 +0100
Message-ID: <20261224-08-1252275-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_123854_639424_0F16FCF3 
X-CRM114-Status: UNSURE (   4.76  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 13:21:15 +0100, Julius Bairaktaris wrote:
> 1/11 to 8/11 are fixes.

I withdraw this series. Too many of my patches are pending, and this one
can wait.

Julius

