Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9A5606A31D
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 02:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HHefXbY9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HML6+tGw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3ynNE3kzihqDEafbDLDnwSTVP1cJSs6C13IaVoCsr0Q=; b=HHefXbY9l/CpAvj+gYqdnpiDYr
	cpbtQREBwIwwY/iINmKJKtKvxHx0wW0u2AGVzXvRyIXJnHh7QtwWuTUYfcFx8q4VRlQWMNbU2IpJl
	PByYMWAinCV6KpL98ZLcqnZdEasod3P0YM+/4nlATh56eRFjEjUWfq2vW1LOC09ZtI7kSVvd7uKJE
	Wcf5+sveEYI2B3E8lnxotuBo85bRXSL6YUtQ3brh6olb1RZGYiokM3tQD59Sgtndoo376/ESqhTt9
	jlTqaleQ+1ModX3hi8q9J0F6jYhxCeEP6S3Q2HfBXh1XCv7cwM7gBjEwMKxfkH3gRzhgrEWtycddM
	mIMmd1zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdf9V-0000000C92y-3fSq;
	Wed, 16 Dec 2026 02:54:01 +0000
Received: from mgamail.intel.com ([192.198.163.7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdf9T-0000000C92V-238Y
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 02:54:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797389639; x=1828925639;
  h=date:from:to:cc:subject:message-id;
  bh=3ynNE3kzihqDEafbDLDnwSTVP1cJSs6C13IaVoCsr0Q=;
  b=HML6+tGwLW0RpDeG6NYkSb0diKatE5mnFA4cgZThHvIpjK0RUcpHOfsI
   3ENouoQuzyr/EHavVRgund3WFYFcUSqA7NhtuDbD7QEMLBuhh/vewBkgn
   IHImWWd+fpeI/qagP38Bq1ENCcFOxbMghmrrEHW2xjR3vIBivScnf9TJM
   QzcZ6H9ayYC/Qy+RMD3aN0eFHYjtuyKIo7fFoPHq03Gg+2QABH4JzvQMD
   8Fi6Ki0GASf9L6LQV1Drztr3XYOE6/hGNApY1/ecmugDFXYCmIAFuA0wg
   Zqt4K9/gnLpCUHL2d2vs3It5IzG2RutxzYBj9Nu9RisnosVwcs2Ck8HQ8
   g==;
X-CSE-ConnectionGUID: v5xfKCsFSS6r67hcEABQqg==
X-CSE-MsgGUID: 4VB6hVbJSLKmjygKpLQ3RQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6326612"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6326612"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:53:56 -0800
X-CSE-ConnectionGUID: qY9hrG0/SjGYCaa4V3qP5g==
X-CSE-MsgGUID: 5ZWs3NpyRiy1EgVQeJ5VdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17360354"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 15 Dec 2026 18:53:54 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdf9M-00000000KGD-3GV0;
	Wed, 16 Dec 2026 02:53:52 +0000
Date: Wed, 16 Dec 2026 10:53:20 +0800
From: kernel test robot <lkp@intel.com>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: ath12k@lists.infradead.org
Subject: [ath:main-pending] BUILD SUCCESS
 91ad980cd33e426bd077149741bff0a135cc0162
Message-ID: <20261216105320.HhMRccyq-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_185359_542134_B8373FC1 
X-CRM114-Status: UNSURE (   3.60  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.9 (-----)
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git main-pending
branch HEAD: 91ad980cd33e426bd077149741bff0a135cc0162  Merge branch 'pending' into main-pending

elapsed time: 4567m

configs tested: 148
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2001-20261212    gcc-14.4.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
arc          randconfig-2000-20261212    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-10.5.0
arc          randconfig-2002-20261212    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2004-20261212    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc         randconfig-r2101-20261212    gcc-13.5.0 cocci
arm          randconfig-2200-20261212    clang-24   smatch
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2001-20261212    gcc-10.5.0
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
hexagon      randconfig-2000-20261212    clang-24
hexagon      randconfig-2001-20261212    clang-24
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2003-20261212    clang-17
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon     randconfig-r2300-20261212    clang-24   sparse
i386         randconfig-2006-20261212    gcc-14
i386         randconfig-2007-20261212    gcc-14
i386         randconfig-2008-20261212    gcc-14
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2012-20261212    gcc-14
i386         randconfig-2100-20261212    gcc-14     cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2103-20261212    gcc-14     cocci
i386         randconfig-2104-20261212    gcc-14     cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2200-20261212    gcc-14     smatch
i386        randconfig-r2100-20261212    gcc-14     cocci
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261212    gcc-16.2.0
loongarch    randconfig-2001-20261212    gcc-13.5.0
loongarch    randconfig-2002-20261212    gcc-15.3.0
loongarch    randconfig-2003-20261212    clang-20
loongarch    randconfig-2200-20261212    clang-24   smatch
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-13.5.0
m68k         randconfig-2001-20261212    gcc-11.5.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261212    gcc-12.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze  randconfig-r2304-20261212    gcc-8.5.0  sparse
mips         randconfig-2000-20261212    clang-17
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2002-20261212    gcc-14.4.0
mips         randconfig-2200-20261212    clang-19   smatch
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261212    gcc-11.5.0
nios2        randconfig-2001-20261212    gcc-11.5.0
nios2        randconfig-2002-20261212    gcc-11.5.0
nios2        randconfig-2003-20261212    gcc-10.5.0
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2102-20261212    gcc-9.5.0  cocci
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    gcc-16.2.0
openrisc     randconfig-2001-20261212    gcc-10.5.0
openrisc     randconfig-2002-20261212    gcc-16.2.0
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc    randconfig-r2104-20261212    gcc-15.3.0 cocci
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2001-20261212    gcc-8.5.0
parisc       randconfig-2002-20261212    gcc-10.5.0
parisc       randconfig-2003-20261212    gcc-16.2.0
parisc64                    defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261212    clang-20
powerpc      randconfig-2001-20261212    clang-24
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2003-20261212    gcc-8.5.0
powerpc      randconfig-2004-20261212    gcc-8.5.0
powerpc     randconfig-r2105-20261212    gcc-9.5.0  cocci
powerpc     randconfig-r2305-20261212    clang-18   sparse
powerpc64    randconfig-2000-20261212    gcc-11.5.0
powerpc64    randconfig-2001-20261212    gcc-10.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2004-20261212    gcc-11.5.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
riscv                       defconfig    clang-19
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2006-20261212    gcc-13.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv       randconfig-r2301-20261212    gcc-15.3.0 sparse
riscv       randconfig-r2303-20261212    gcc-15.3.0 sparse
s390                        defconfig    clang-23
s390         randconfig-2006-20261212    gcc-9.5.0
s390         randconfig-2007-20261212    gcc-8.5.0
s390         randconfig-2200-20261212    clang-17   smatch
sh                          defconfig    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2001-20261212    gcc-10.5.0
sh           randconfig-2002-20261212    gcc-12.5.0
sh           randconfig-2003-20261212    gcc-14.4.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2005-20261212    gcc-10.5.0
sh           randconfig-2006-20261212    gcc-16.2.0
sh           randconfig-2007-20261212    gcc-16.2.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-16.2.0
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2002-20261212    gcc-16.2.0
sparc        randconfig-2003-20261212    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261212    gcc-11.5.0
sparc64      randconfig-2002-20261212    gcc-13.5.0
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64     randconfig-r2302-20261212    gcc-11.5.0 sparse
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    clang-24
um           randconfig-2001-20261212    clang-17
um           randconfig-2002-20261212    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2200-20261212    clang-24   smatch
um          randconfig-r2103-20261212    clang-24   cocci
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2000-20261212    clang-23
x86_64       randconfig-2001-20261212    clang-23
x86_64       randconfig-2002-20261212    gcc-12
x86_64       randconfig-2003-20261212    gcc-14
x86_64       randconfig-2004-20261212    gcc-14
x86_64       randconfig-2005-20261212    gcc-14
x86_64       randconfig-2006-20261212    clang-23
x86_64       randconfig-2007-20261212    clang-23
x86_64       randconfig-2008-20261212    gcc-14
x86_64       randconfig-2009-20261212    gcc-14
x86_64       randconfig-2010-20261212    clang-23
x86_64       randconfig-2011-20261212    gcc-14
x86_64       randconfig-2200-20261212    clang-23   smatch
xtensa       randconfig-2000-20261212    gcc-14.4.0
xtensa       randconfig-2002-20261212    gcc-14.4.0
xtensa       randconfig-2003-20261212    gcc-16.2.0
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

