Received: from mail-oo1-f73.google.com (mail-oo1-f73.google.com [209.85.161.73])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9B520DE3
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 19:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.161.73
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770663975; cv=none; b=kKXVBoZxuGV/l06eJFUuREHPSdsL+Oi6GDREvnbt4rI4swhxMiTRL/b/XeMMA3sqrzuM49KOd0vqwYCFKw8Suzsd5V120B3SYj3E1YRIIOE9LTjWfVb4WInbCwgAxnjEaJTyL1KoH4lJL5UjTyzODa6syNi8g7IwYHGLI1mJGL4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770663975; c=relaxed/simple;
	bh=DZVBNSCZecWtVt9S9CVhMglkHjyyUM0vOF+GWDSxvVs=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=TiJSue6592p46dKp3eFqm7paTV51kZXc/3WXrAO0MiNag7HBwndY03K6RwVCacM7nijVWjRFnJQRACLO79Y4c7E9SoZBexi2nGq48Zz9NnPrFFMRNLi4rQP0fsmI11/4bBUG8FZs4gFOtWd/PzA8LoSkAF1TsD7CdmB53f23R9w=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=S9HPdhdZ; arc=none smtp.client-ip=209.85.161.73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="S9HPdhdZ"
Received: by mail-oo1-f73.google.com with SMTP id 006d021491bc7-66ae8dc8e36so12772196eaf.1
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 11:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1770663974; x=1771268774; darn=lists.linux.dev;
        h=cc:to:from:subject:message-id:mime-version:date:from:to:cc:subject
         :date:message-id:reply-to;
        bh=e2HpgCh3GJlzMEOowH+0CKxCLu/yx8DsmALRhJjlfYc=;
        b=S9HPdhdZJ8ymcUQmyeOVcTLXki1sMrJo1H3E6skT79C2/lQxI755E83uYXzBcgEmO6
         6dYdIM+68WpgR0xn4S19iebDnjIYBgk9MvWHy9X60kigfApxu6XN3WtaaBzOe8TyXoc4
         vkseJODqYgryyuCmUrCNjiCl2zumtDVJ8RCmIOMFhMCBWaog/3LIYNtDSbBrvTsZIa4f
         9EBSoDEZr+z1KWNRvTbXKC/xun5XHuPq2KG0w7GtucK3V6Rb9RLmPO+4jWfd8m8cXRs/
         yo+qByL2MfMpQNSIm3JTCG7cF2MAXtR56yJsAWlBB5rghDRm7k04rOsXQDXKm/TdBJfa
         8Isw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770663974; x=1771268774;
        h=cc:to:from:subject:message-id:mime-version:date:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=e2HpgCh3GJlzMEOowH+0CKxCLu/yx8DsmALRhJjlfYc=;
        b=EkUCZCJLM9nPdev5mjT1RCEg1BxLwR/2PZZQGcPAP5cOk7QLHWZCtVEmTKQpdnAl8O
         Ar3DTvIr0YOJU86ulApPgRc9eJDjRXkzlhxVhxz6RefujAY2uC2KoEoCwKF4vCskjgvk
         ZEPeupUMNa/xOTa3Fha4WjZcJyBLdnKVm+2QbR1TuqVBEbu0frBNTMl+GqJD1WOybtzc
         lPkJ0+MlybHROamQ28XrqjEsipEHDEZOCPExh9tmg1qUKsm9P1/V4pLaSj6jnsdLHRwS
         +yFFOkmoTBF66z6VSD2CTLf0cKPcO2OPqAVDlpMuP7oF4uUyW2XwgA/IoDeXfOX55jIW
         A6xA==
X-Forwarded-Encrypted: i=1; AJvYcCVFaD3GgpnqjBdmSDZcVzhLdh5Artz6a6pr3B5ZPCUf2WHy9ozh/Q1kQBOvkJppBE3BwxW7@lists.linux.dev
X-Gm-Message-State: AOJu0YwTMwQBjw6H8VELMVsrK2v8B0DJYLIc5nyH/H6zqiJgQGDXCxk5
	LMxLi51HRvQc8Nm2CPDx3eOTbBl++qJTMASzA7mcLk3v02IqBTd959+Xq1HWjKH06QCG0xnvSTd
	tH0wOug==
X-Received: from japv18.prod.google.com ([2002:a02:cbb2:0:b0:5ce:5b3c:f8c3])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:6ae6:b0:663:8c6:97a1
 with SMTP id 006d021491bc7-66d0c85409bmr5061261eaf.61.1770663974501; Mon, 09
 Feb 2026 11:06:14 -0800 (PST)
Date: Mon,  9 Feb 2026 19:06:01 +0000
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
X-Mailer: git-send-email 2.53.0.239.g8d8fc8a987-goog
Message-ID: <20260209190605.1564597-1-avagin@google.com>
Subject: [PATCH 0/4 v3] exec: inherit HWCAPs from the parent process
From: Andrei Vagin <avagin@google.com>
To: Kees Cook <kees@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Cyrill Gorcunov <gorcunov@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Chen Ridong <chenridong@huawei.com>, Christian Brauner <brauner@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Eric Biederman <ebiederm@xmission.com>, 
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Michal Koutny <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"

This patch series introduces a mechanism to inherit hardware capabilities
(AT_HWCAP, AT_HWCAP2, etc.) from a parent process when they have been
modified via prctl.

To support C/R operations (snapshots, live migration) in heterogeneous
clusters, we must ensure that processes utilize CPU features available
on all potential target nodes. To solve this, we need to advertise a
common feature set across the cluster.

Initially, a cgroup-based approach was considered, but it was decided
that inheriting HWCAPs from a parent process that has set its own
auxiliary vector via prctl is a simpler and more flexible solution.

This implementation adds a new mm flag MMF_USER_HWCAP, which is set when the
auxiliary vector is modified via prctl(PR_SET_MM_AUXV). When execve() is
called, if the current process has MMF_USER_HWCAP set, the HWCAP values are
extracted from the current auxiliary vector and inherited by the new process.

The first patch fixes AUXV size calculation for ELF_HWCAP3 and ELF_HWCAP4
in binfmt_elf_fdpic and updates AT_VECTOR_SIZE_BASE.

The second patch implements the core inheritance logic in execve().

The third patch adds a selftest to verify that HWCAPs are correctly
inherited across execve().

v3: synchronize saved_auxv access with arg_lock

v1: https://lkml.org/lkml/2025/12/5/65
v2: https://lkml.org/lkml/2026/1/8/219

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Chen Ridong <chenridong@huawei.com>
Cc: Christian Brauner <brauner@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Eric Biederman <ebiederm@xmission.com>
Cc: Kees Cook <kees@kernel.org>
Cc: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: Michal Koutny <mkoutny@suse.com>
Cc: Cyrill Gorcunov <gorcunov@gmail.com>

Andrei Vagin (3):
  binfmt_elf_fdpic: fix AUXV size calculation for ELF_HWCAP3 and ELF_HWCAP4
  exec: inherit HWCAPs from the parent process
  mm: synchronize saved_auxv access with arg_lock
  selftests/exec: add test for HWCAP inheritance

 fs/binfmt_elf.c                              |   8 +-
 fs/binfmt_elf_fdpic.c                        |  14 ++-
 fs/exec.c                                    |  64 ++++++++++++
 fs/proc/base.c                               |  12 ++-
 include/linux/auxvec.h                       |   2 +-
 include/linux/binfmts.h                      |  11 ++
 include/linux/mm_types.h                     |   2 +
 kernel/fork.c                                |   8 ++
 kernel/sys.c                                 |  30 +++---
 tools/testing/selftests/exec/.gitignore      |   1 +
 tools/testing/selftests/exec/Makefile        |   1 +
 tools/testing/selftests/exec/hwcap_inherit.c | 104 +++++++++++++++++++
 12 files changed, 231 insertions(+), 26 deletions(-)
 create mode 100644 tools/testing/selftests/exec/hwcap_inherit.c

-- 
2.52.0.351.gbe84eed79e-goog

