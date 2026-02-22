Received: from mail-pl1-f193.google.com (mail-pl1-f193.google.com [209.85.214.193])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22A014A8E
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.193
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771897; cv=none; b=rffLVxB41bCVhASCdlpvkV1bnbZmuTtuUo6ibPdrMys8wjnlcUzEea5AVEeRRcX7xH21VAdKajuiLTslfK/LLVIB41LV38plKxpR3NpuCi///lRaGQuBt5xUwdUtTDyoUcOYDr2K2F2fQBsKVTJFmK0kaILfqr7yckEgUKmnNtA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771897; c=relaxed/simple;
	bh=CB+5hAnFHph5CkHxoGfzScoXU7a1U0Cz0/Mr6ta5MC8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=OjntvZwXJkN83yzxe/yI8CqdzIJhWEdtleNAf16sS1YiPJuxZYC3IvwqdYFbQjoCnrl82Yk2L/X2secwKd78L55OwfiQmAtIfM00RAQYWdT0Tc7FDfxsIRMpgrXelUCwNI74ua4uLPe+tBRAnjUhA5HS30kOftDFU31dpiJMTm0=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=CTPbGGWa; arc=none smtp.client-ip=209.85.214.193
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="CTPbGGWa"
Received: by mail-pl1-f193.google.com with SMTP id d9443c01a7336-2a8a7269547so34369625ad.0
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771894; x=1772376694; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to;
        bh=AsRzc0Ag3RIJloCiWeBshJe5TmAfUBC0XU+aMhJBAkU=;
        b=CTPbGGWay5v3gtyt5K13a61hqzGyWv/Lo8zwG3Y20FDY2yUtoB/Jz9AAlFLEkpB4u8
         yEnxJmCcIOJl+CThQiXlfLbAWLbCP6tZcxaO4oJftD2pNZMZMOZS1UIoYrI0P95Uqut2
         jNYfQDtYA63BM8TkD2pCmm31u3AbvYpWkmIT3v3AnHP3FGMw70FbhlyFkhIHe0SIW5pW
         wgfrgX5DVrQjt9XExSiTTw3/rwlnhKJirC4IZ5B9WV+7U0B9neATQZQ304uF40XhPFYk
         pSgGIH/6Xj6AAQscZdjC1Lve0+w4r+HihSdBGPik4JY6eI2t87ELYLs92OJ/Yf34KUB8
         Zt8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771894; x=1772376694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=AsRzc0Ag3RIJloCiWeBshJe5TmAfUBC0XU+aMhJBAkU=;
        b=rqbGjCEQM40sMHLfEMk9dJQ1GkAluzfPDdQOaLP861rCj+1Xef897mbF3xYnEJIoHs
         1yUtJq5TYiKxh26eBSwgKg7AlEg7QHdVfH3WfRoReoeFhpapsqXST8GqE7XXMxDDX9ND
         OCXuISSaGY/d66y0c03uvB4nZnRjxjeW01TuwJcaG/m7nqTb717WJZrRRmR2dQxjr6/C
         5z84cH2WMne31PZmMDr4w+TRXjq0YIt4JEVU8VnVSVj/EgIdBkPmMblWQmbDmHGkXfNq
         hGuC4Im37mTVcvK96zNCszLQiTkCRR1ZD52fc0V8NX7uqKs75DxpV1pi1CyrpAWspb/t
         Or9Q==
X-Forwarded-Encrypted: i=1; AJvYcCXN/4GZRgx+GU/5XvMtXanAvSMP5opAndmMUYUfzr00Gi+y9bFw0YmcIa3TNS7e0K7zCrvG@lists.linux.dev
X-Gm-Message-State: AOJu0Ywkg2fqamMP/DLxKTGsPT/w4Ayn/KBvFjPpTcA9nHtDOlRR5PG3
	nhDfw6ZZCIjiF1agbx3MiKxmQb1AYavychhJbiniHfMkap+4U5vzNcqG
X-Gm-Gg: AZuq6aJzjJgkE/w0cpx20/M+fa11p21n+aRRoUV7voozHmqOIyRGhbJjI0ls3Qz2jiH
	0AuHoEzLZ4lez2Pg0GmpHUwTBBOgMpfn1XOuog5LiUmZTB0ebvo3wddKxL9RhZBHXk8EsQkdhg9
	naD4c3YnV/bNEVOTtwydKI/8sNz/PiKaGXKa9DNhgWxkGq+Nd82rw2fcbuv7QKlzEufgEmcpQCv
	2TKJRXyKQzb4GOtGI8laDXKBfcaPQjhXTOXcsUB0iikQqe8G/saifckZK1MwcOvfspAvhpZ6z7S
	6AG0Z57XKlzInekNZ8Js40nFg2wCbUUdQGVZMU+XPp5/1YmUHaMa80D0zlRWnKxELjjqf/AFOz2
	hLpAR/yxVReBtb6dpiySfbDaDcnTBRsYLigwmubuuXONeX2zsUIpOiLSW41IvP69Vv1zS9zunJl
	GbvU5LQARNe7NZX0yzODZ8vBzy10rZn7qv+B0bxPl4wR22AHtpoCInTUQ=
X-Received: by 2002:a17:902:cf4c:b0:2a9:5b48:2b50 with SMTP id d9443c01a7336-2ad743e281bmr60810845ad.3.1771771894035;
        Sun, 22 Feb 2026 06:51:34 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:51:33 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: Bhavik Sachdev <b.sachdev1904@gmail.com>,
	linux-man@vger.kernel.org,
	criu@lists.linux.dev,
	Andrei Vagin <avagin@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Jeff Layton <jlayton@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>
Subject: [PATCH v2 00/10] man/man2/statmount.2: Document New Features
Date: Sun, 22 Feb 2026 20:15:50 +0530
Message-ID: <cover.1771771560.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello Everyone!

This patchset documents all the new features added to statmount() since
the syscall was first introduced.

I did work on the STATMOUNT_BY_FD changes and I have tried my best to
understand rest of the features and document them.

I have cc'ed the authors of all these new features, please let me know
your thoughts.

This patchset is also available on github [1].

Changes from v1 to v2:

- Appended Linux versions to document in which version new fields were
  introduced.
- Fixed formatting issues and wording problems pointed out by Alex
  during review.
- Reworded STATMOUNT_{UIDMAP,GIDMAP} to better explain the feature.

Changes from RFC to v1:

- Document req.mnt_ns_fd as well.
- Fix all lint errors generated by running
`make -R lint-man man/man2/statmount.2`.

[1]: https://github.com/bsach64/man-pages/tree/man.2.statmount.v2

Bhavik Sachdev (10):
  man/man2/statmount.2: Document req.mnt_ns_id and STATMOUNT_MNT_NS_ID
  man/man2/statmount.2: Document STATMOUNT_MNT_OPTS
  man/man2/statmount.2: Document STATMOUNT_FS_SUBTYPE
  man/man2/statmount.2: Document STATMOUNT_SB_SOURCE
  man/man2/statmount.2: Document STATMOUNT_OPT_ARRAY
  man/man2/statmount.2: Document STATMOUNT_OPT_SEC_ARRAY
  man/man2/statmount.2: Document STATMOUNT_{UIDMAP,GIDMAP}
  man/man2/statmount.2: Document STATMOUNT_SUPPORTED_MASK
  man/man2/statmount.2: Document req.mnt_ns_fd
  man/man2/statmount.2: Document STATMOUNT_BY_FD

 man/man2/statmount.2 | 176 ++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 172 insertions(+), 4 deletions(-)

-- 
2.53.0

