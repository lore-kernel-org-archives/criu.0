Received: from mail-oi1-f202.google.com (mail-oi1-f202.google.com [209.85.167.202])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FF21E7C12
	for <criu@lists.linux.dev>; Fri,  5 Dec 2025 00:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.202
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1764896327; cv=none; b=EzVl8Eza1ht74QcG0GqhbsNCAujgPgbXh/KHkJ2BHFDnJJm/fzQJyZz9sUsL+zBVc08wF8cGRw6jRHvVt0c+t+jGmFHmbnag0ZPcjYn0rGnoWCmIOQvu9ntnp0nEldIiHAoFlp/ltv4Dv2NGhPg3DONHqlxcHHQQvtgeP2wuOQU=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1764896327; c=relaxed/simple;
	bh=CIVMhsmo/TLmEOyl5Xrhk9a4+n50fRfvlX0rCbVLbJQ=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=jJQqNeq7sh/MQzWnQhT8gzaEJIPuQR7kOb3HNX5TJTCAi/EIXRLsj9tJmSYedIvLldJ33sYsCd4+eiD9CUoAhb4cfqIyyFfwP0jUEFvYVCexBYD9OKV8jmZkek3mznUD0TN3RVcI5ueQUW0uhwsbDMETHIZJShr3/FfHlXCYO/w=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=F1MWpOsA; arc=none smtp.client-ip=209.85.167.202
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="F1MWpOsA"
Received: by mail-oi1-f202.google.com with SMTP id 5614622812f47-4530ea23ce6so2364198b6e.1
        for <criu@lists.linux.dev>; Thu, 04 Dec 2025 16:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1764896325; x=1765501125; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:from:subject:message-id
         :mime-version:date:from:to:cc:subject:date:message-id:reply-to;
        bh=OkIFDglYe+NNTa2m54quJMQQhad7qn1qBiLg81dFGHA=;
        b=F1MWpOsAQx9FXrZwg7poUMnXpXFtQn2591viLNAgZWAjwadjGuwhYQvsx/V00f4++L
         nFGoHYA7v+mtk5XAJRpYPKHmZumkP8RIvd7kZk5gXzVCZPoqemj+ba5/MRp/EIGEbI1K
         clFe7xYW4peFc0yJg1gpyUf+QCGzo9JBICLdLVgGvTqyuj4NxBSbBL1lQ71pzXTfLx6A
         jL7I9uG8vF36gBR1hrPGam9b9zmE7TI02wVTYrGaziQl2RgcfuzzxadXeHbLEWgaqVZ4
         yFbvG5pJhpHWE+s3DU+nf+B4KRZvdrQvzafLVKQSH2gGbLHFGrmkTaph13Z6X9hhZHBD
         ps+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1764896325; x=1765501125;
        h=content-transfer-encoding:cc:to:from:subject:message-id
         :mime-version:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=OkIFDglYe+NNTa2m54quJMQQhad7qn1qBiLg81dFGHA=;
        b=askwwyvoNxBqOUDO2PpPBNHAGcmRwHzgz639B7NqftjeW+kchVUP43UQDmW86V6pwo
         PpNV8ycarNNRYxt2SPurIXHyZyr6WIN9hIWLMs8jWi4xVelGzHdX+muun+uARhjYkBgL
         3zcDZDnlHEppCYSTlv/8uSzPsg915taxqG0/uI+79a0LdTYHOv4PCl0skIwUB4WjtUwk
         utagVdZLRvgt0FvfOpAnqM3iZRi2bYp6yfG1JcLd42BeSS/vd6opH+OodAgIeplMsGLO
         pfbYeakXqvVadpxFFy9Om+s/w/kTxLWnkrNlP/SFpJkQiIUbYyaSL6OLmP1B0+EeT3Q4
         CZxQ==
X-Forwarded-Encrypted: i=1; AJvYcCV8D/YOIFjkhXemKlZYLaptc2D1WMjPjBYWLn6/D+TfSJ2943LkDZoUXcCNG0CWSIQ7z034@lists.linux.dev
X-Gm-Message-State: AOJu0Yw5oLa+I9QQ6EsUUnsliGdeSLo5dynVJ0UTtzFof55p8w7v1GyA
	BSGaz7s5AXbzRRhmjSCNo7XsCUA8mR/+6wpESR8SXSorYujdGRtwuUzkriGabfD4tlWfkY5ixKz
	yGxjtwA==
X-Google-Smtp-Source: AGHT+IHj0LPEa/ejQQf0MUYWeJwJfYADQwqU4BCYqxCRyoUpapAb59gw8xQzZvkTJOVDLbICm1TVHGWi4NY=
X-Received: from ioby11.prod.google.com ([2002:a6b:d80b:0:b0:949:806:8e17])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:2383:b0:44d:aa8b:58f6
 with SMTP id 5614622812f47-45379d21b91mr2858055b6e.1.1764896324986; Thu, 04
 Dec 2025 16:58:44 -0800 (PST)
Date: Fri,  5 Dec 2025 00:58:28 +0000
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
X-Mailer: git-send-email 2.52.0.223.gf5cc29aaa4-goog
Message-ID: <20251205005841.3942668-1-avagin@google.com>
Subject: [PATCH 0/3] cgroup/misc: Add hwcap masks to the misc controller
From: Andrei Vagin <avagin@google.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, criu@lists.linux.dev, 
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	"=?UTF-8?q?Michal=20Koutn=C3=BD?=" <mkoutny@suse.com>, Vipin Sharma <vipinsh@google.com>, Jonathan Corbet <corbet@lwn.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This patch series introduces a mechanism to mask hardware capabilities
(AT_HWCAP) reported to user-space processes via the misc cgroup
controller.

To support C/R operations (snapshots, live migration) in heterogeneous
clusters, we must ensure that processes utilize CPU features available
on all potential target nodes. To solve this, we need to advertise a
common feature set across the cluster. This patchset allows users to
configure a mask for AT_HWCAP, AT_HWCAP2. This ensures that applications
within a container only detect and use features guaranteed to be
available on all potential target hosts.

The first patch adds the mask interface to the misc cgroup controller,
allowing users to set masks for AT_HWCAP, AT_HWCAP2...

The second patch adds a selftest to verify the functionality of the new
interface, ensuring masks are applied and inherited correctly.

The third patch updates the documentation.

Cc: Kees Cook <kees@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: "Michal Koutn=C3=BD" <mkoutny@suse.com>
Cc: Vipin Sharma <vipinsh@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>

Andrei Vagin (3):
  cgroup, binfmt_elf: Add hwcap masks to the misc controller
  selftests/cgroup: Add a test for the misc.mask cgroup interface
  Documentation: cgroup-v2: Document misc.mask interface

 Documentation/admin-guide/cgroup-v2.rst    |  25 ++++
 Documentation/arch/arm64/elf_hwcaps.rst    |  21 ++++
 fs/binfmt_elf.c                            |  24 +++-
 include/linux/misc_cgroup.h                |  25 ++++
 kernel/cgroup/misc.c                       | 126 +++++++++++++++++++++
 tools/testing/selftests/cgroup/.gitignore  |   1 +
 tools/testing/selftests/cgroup/Makefile    |   2 +
 tools/testing/selftests/cgroup/config      |   1 +
 tools/testing/selftests/cgroup/test_misc.c | 114 +++++++++++++++++++
 9 files changed, 335 insertions(+), 4 deletions(-)
 create mode 100644 tools/testing/selftests/cgroup/test_misc.c
